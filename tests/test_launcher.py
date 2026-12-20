import base64
import hashlib
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import time
import unittest


class LauncherTest(unittest.TestCase):
    def test_framework_recovery(self):
        source = (Path(__file__).resolve().parents[1] / "ZenKOReader.sh").read_text()
        cases = [
            # KUAL installed, KOReader restores UI, exit code, shutdown signal
            (False, False, 0, False),
            (False, False, 7, False),
            (False, False, 0, True),
            (False, True, 0, False),
            (False, True, 7, False),
            (True, False, 0, False),
            (True, False, 7, False),
            (True, False, 0, True),
            (True, True, 0, False),
            (True, True, 7, False),
        ]
        for kual, restored, exit_code, send_term in cases:
            with self.subTest(kual=kual, restored=restored,
                              exit_code=exit_code, send_term=send_term):
                with tempfile.TemporaryDirectory() as directory:
                    root = Path(directory)
                    (root / "koreader").mkdir()
                    (root / "upstart").mkdir()
                    if kual:
                        (root / "extensions/kual").mkdir(parents=True)
                    scripts = {
                        "koreader/koreader.sh": """#!/bin/sh
printf 'koreader %s\n' "$*" >> "$MOCK_ROOT/events"
if [ "$MOCK_SEND_TERM" = 1 ]; then
    [ "$PPID" != "$MOCK_TEST_PID" ] || exit 99
    kill -TERM "$PPID"
fi
if [ "$MOCK_RESTORED" = 1 ]; then
    touch "$MOCK_ROOT/running"
fi
exit "$MOCK_EXIT"
""",
                        "status": """#!/bin/sh
[ "$1" = lab126_gui ] || exit 1
if [ -f "$MOCK_ROOT/running" ]; then
    echo 'lab126_gui start/running, process 123'
else
    echo 'lab126_gui stop/waiting'
fi
""",
                        "start": """#!/bin/sh
printf 'start %s\n' "$*" >> "$MOCK_ROOT/events"
touch "$MOCK_ROOT/running"
""",
                    }
                    for name, content in scripts.items():
                        path = root / name
                        path.write_text(content)
                        path.chmod(0o755)
                    launcher = root / "ZenKOReader.sh"
                    launcher.write_text(source.replace("/mnt/us", directory)
                                        .replace("/etc/upstart", str(root / "upstart")))
                    result = subprocess.run(
                        ["sh", str(launcher)], capture_output=True, text=True,
                        timeout=5, env={**os.environ,
                                       "PATH": directory + os.pathsep + os.environ["PATH"],
                                       "MOCK_ROOT": directory,
                                       "MOCK_RESTORED": str(int(restored)),
                                       "MOCK_EXIT": str(exit_code),
                                       "MOCK_SEND_TERM": str(int(send_term)),
                                       "MOCK_TEST_PID": str(os.getpid())},
                    )
                    self.assertEqual(result.returncode, exit_code, result.stderr)
                    args = "--kual --framework_stop" if kual else "--framework_stop"
                    events = ["koreader " + args]
                    if not restored:
                        events.append("start lab126_gui")
                    self.assertEqual((root / "events").read_text().splitlines(), events)
                    self.assertTrue((root / "running").exists())

    def run_splash(self, root, fbink_exit=0, luajit=None, stop_ui=True, start_reader=True):
        """Run the launcher with a KOReader that (by default) stops the UI, like the real one."""
        source = (Path(__file__).resolve().parents[1] / "ZenKOReader.sh").read_text()
        for name in ("koreader/resources", "upstart", "libkh/bin"):
            (root / name).mkdir(parents=True, exist_ok=True)
        (root / "running").touch()
        scripts = {
            "libkh/bin/fbink": f"""#!/bin/sh
state=up
[ -f "$MOCK_ROOT/running" ] || state=down
echo "$state $*" >> "$MOCK_ROOT/draws"
cp "$MOCK_ROOT"/koreader/resources/zenos-splash-*.png "$MOCK_ROOT/drawn.png"
exit {fbink_exit}
""",
            "koreader/koreader.sh": f"""#!/bin/sh
echo "koreader $*" >> "$MOCK_ROOT/events"
[ {int(stop_ui)} = 1 ] || exit 7
trap '' TERM
kill -TERM 0  # The framework's SIGTERM reaches the whole process group.
sleep 0.3
rm "$MOCK_ROOT/running"
sleep 1.25
[ {int(start_reader)} = 1 ] || exit 7
touch "$MOCK_ROOT/reader-started"
sleep 1
echo reader >> "$MOCK_ROOT/draws"
sleep 0.5
touch "$MOCK_ROOT/running"
exit 7
""",
            "status": """#!/bin/sh
if [ -f "$MOCK_ROOT/running" ]; then
    echo 'lab126_gui start/running, process 123'
else
    echo 'lab126_gui stop/waiting'
fi
""",
            "usleep": "#!/bin/sh\nsleep \"$(echo \"$1 / 1000000\" | bc -l)\"\n",
            "pidof": "#!/bin/sh\n[ -f \"$MOCK_ROOT/reader-started\" ]\n",
        }
        if luajit:
            (root / "koreader/luajit").symlink_to(luajit)
        for name, content in scripts.items():
            (root / name).write_text(content)
            (root / name).chmod(0o755)
        launcher = root / "ZenKOReader.sh"
        launcher.write_text(source.replace("/mnt/us", str(root))
                            .replace("/etc/upstart", str(root / "upstart")))
        result = subprocess.run(
            ["sh", str(launcher)], capture_output=True, text=True, timeout=10,
            start_new_session=True,
            env={**os.environ, "MOCK_ROOT": str(root),
                 "PATH": str(root) + os.pathsep + os.environ["PATH"]})
        self.assertEqual(result.returncode, 7, result.stderr)
        self.assertEqual((root / "events").read_text(), "koreader --framework_stop\n")
        return source

    @unittest.skipUnless(shutil.which("luajit"), "needs luajit")
    def test_splash(self):
        for fbink_exit in (0, 1):
            with self.subTest(fbink_exit=fbink_exit), \
                    tempfile.TemporaryDirectory() as directory:
                root = Path(directory)
                # Left by an older version with another image, and by an interrupted launch.
                (root / "koreader/resources").mkdir(parents=True)
                (root / "koreader/resources/zenos-splash-old.png").touch()
                (root / "koreader/resources/zenos-splash-old.png.tmp").touch()
                source = self.run_splash(root, fbink_exit, shutil.which("luajit"))
                splash = base64.b64decode(
                    source.split("\n# Splash: data:image/png;base64,", 1)[1])
                self.assertEqual((root / "drawn.png").read_bytes(), splash)
                # Kept under a name that changes with the image, unless it can't be drawn.
                name = f"zenos-splash-{hashlib.md5(splash).hexdigest()[:8]}.png"
                self.assertEqual([path.name for path in (root / "koreader/resources").glob("zenos-*")],
                                 [] if fbink_exit else [name])
                draws = [line.split()[0] for line in
                         (root / "draws").read_text().splitlines()]
                # On launch, when the UI is down, when KOReader starts, never over its UI.
                self.assertEqual(draws, ["up", "reader"] if fbink_exit
                                 else ["up", "down", "down", "reader"])

    def test_splash_is_reused(self):
        source = (Path(__file__).resolve().parents[1] / "ZenKOReader.sh").read_text()
        name = re.search(r"zenos-splash-\w+\.png", source)[0]
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "koreader/resources").mkdir(parents=True)
            (root / "koreader/resources" / name).write_text("kept")
            self.run_splash(root)  # Without luajit, so it can't be decoded again.
            self.assertEqual((root / "drawn.png").read_text(), "kept")
            self.assertEqual((root / "koreader/resources" / name).read_text(), "kept")

    def test_splash_decode_failure_still_launches(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            self.run_splash(root)
            self.assertFalse((root / "drawn.png").exists())

    @unittest.skipUnless(shutil.which("luajit"), "needs luajit")
    def test_splash_stops_waiting_when_koreader_exits(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            self.run_splash(root, luajit=shutil.which("luajit"), stop_ui=False)
            time.sleep(0.5)
            (root / "running").unlink()
            time.sleep(0.5)
            self.assertEqual(len((root / "draws").read_text().splitlines()), 1)

    @unittest.skipUnless(shutil.which("luajit"), "needs luajit")
    def test_splash_when_reader_never_starts(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            self.run_splash(root, luajit=shutil.which("luajit"), start_reader=False)
            time.sleep(0.5)
            (root / "reader-started").touch()
            time.sleep(0.5)
            draws = [line.split()[0] for line in
                     (root / "draws").read_text().splitlines()]
            self.assertEqual(draws, ["up", "down"])


if __name__ == "__main__":
    unittest.main()
