#!/bin/sh
# Name: ZenOS
# Author: ZenLabs
# Icon: data:image/png;base64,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
# DontUseFBInk

set -u

SCRIPT_VERSION="1.1.4"
USB_ROOT="/mnt/us"
LOG_FILE="$USB_ROOT/ZenKOReader.log"
KOREADER_SH="$USB_ROOT/koreader/koreader.sh"
# KOReader's own fbink is built without image support, so use the one from the hotfix.
FBINK="$USB_ROOT/libkh/bin/fbink"
# Decoded once and kept. The name has the image's md5, so a new image replaces the old copy.
SPLASH_FILE="$USB_ROOT/koreader/resources/zenos-splash-fd5eff98.png"
OTA_SERVER="https://ota.koreader.rocks/"
KO_CHANNEL="stable"
ZENOS_URL="https://github.com/xZenLabs/zen-os/releases/latest/download/zenos.koplugin.zip"
ZENPM_RELEASES="https://github.com/xZenLabs/zen-pm/releases"

log() {
    echo
    echo "############################################################"
    echo "# ZenKOReader"
    echo "# $*"
    echo "############################################################"
    write_log_file "$*"
    screen_status "$*"
}

die() {
    log "$*"
    exit 1
}

have() {
    command -v "$1" >/dev/null 2>&1
}

write_log_file() {
    [ -d "$USB_ROOT" ] || return
    [ -w "$USB_ROOT" ] || return

    timestamp=$(date '+%Y-%m-%d %H:%M:%S' 2>/dev/null || echo "unknown-time")
    {
        echo
        echo "############################################################"
        echo "# ZenKOReader v$SCRIPT_VERSION"
        echo "# $timestamp"
        echo "# $*"
        echo "############################################################"
    } >> "$LOG_FILE" 2>/dev/null || true
}

eips_bin() {
    for bin in /usr/sbin/eips /usr/bin/eips /bin/eips; do
        [ -x "$bin" ] && {
            echo "$bin"
            return 0
        }
    done

    command -v eips 2>/dev/null && return 0
    return 1
}

screen_status() {
    message="$1"

    eips=$(eips_bin) || return

    line1=$(printf '%s' "$message" | cut -c1-44)
    line2=$(printf '%s' "$message" | cut -c45-88)
    line3=$(printf '%s' "$message" | cut -c89-132)

    "$eips" -c >/dev/null 2>&1
    "$eips" -c >/dev/null 2>&1
    "$eips" 0 1 "################################################" >/dev/null 2>&1
    "$eips" 0 2 "#              ZENKOREADER INSTALL             #" >/dev/null 2>&1
    "$eips" 0 3 "################################################" >/dev/null 2>&1
    "$eips" 2 5 "$line1" >/dev/null 2>&1
    [ -n "$line2" ] && "$eips" 2 6 "$line2" >/dev/null 2>&1
    [ -n "$line3" ] && "$eips" 2 7 "$line3" >/dev/null 2>&1
    "$eips" 0 10 "Please wait. Do not exit." >/dev/null 2>&1
}

download_to() {
    url="$1"
    output="$2"

    if have curl; then
        curl --fail --location --connect-timeout 15 --retry 2 -o "$output" "$url"
    elif have wget; then
        wget -O "$output" "$url"
    else
        die "curl or wget is required to download KOReader."
    fi
}

kindle_ota_zsync() {
    if [ -e /lib/ld-linux-armhf.so.3 ]; then
        echo "koreader-kindlehf-latest-$KO_CHANNEL.zsync"
        return
    fi

    [ -r /proc/usid ] || die "Cannot read /proc/usid to determine Kindle model."
    usid=$(sed -n '1p' /proc/usid)
    lead=$(printf '%s' "$usid" | cut -c1)

    if [ "$lead" = "B" ] || [ "$lead" = "9" ]; then
        code=$(printf '%s' "$usid" | cut -c3-4)

        case "$code" in
            02|03|04|05|09|08|06|0A)
                echo "koreader-kindle-legacy-latest-$KO_CHANNEL.zsync"
                ;;
            0E|23|0F|11|10|12|24|1B|1D|1F|1C|20)
                echo "koreader-kindle-latest-$KO_CHANNEL.zsync"
                ;;
            D4|5A|D5|D6|D7|D8|F2|17|60|F4|F9|62|61|5F|C6|DD|13|54|2A|4F|52|53)
                echo "koreader-kindlepw2-latest-$KO_CHANNEL.zsync"
                ;;
            *)
                die "Unknown Kindle model code: $code"
                ;;
        esac
    else
        code=$(printf '%s' "$usid" | cut -c4-6)

        case "$code" in
            0G1|0G2|0G4|0G5|0G6|0G7|0KB|0KC|0KD|0KE|0KF|0KG|0LK|0LL|\
            0GC|0GD|0GR|0GS|0GT|0GU|0LM|0LN|0LP|0LQ|0P1|0P2|0P6|0P7|\
            0P8|0S1|0S2|0S3|0S4|0S7|0SA|0DU|0K9|0KA|0PP|0T1|0T2|\
            0T3|0T4|0T5|0T6|0T7|0TJ|0TK|0TL|0TM|0TN|102|103|16Q|\
            16R|16S|16T|16U|16V|10L|0WF|0WG|0WH|0WJ|0VB|11L|0WQ|\
            0WP|0WN|0WM|0WL|1Q0|1PX|1VD|21A|2BJ|2DK|1LG|219|2BH|\
            22D|25T|23A|2AQ|2AP|1XH|22C|27J|2BL|263|227|2BM|23L|\
            23M|270|3H2|3H4|3H6|3H7|3H9|3JT|3J6|455|456|4EP|34X|\
            3HB|A89|3L2|3L3|3L4|3L5|3L6|3KM|33W|33X|346|349|3H3|\
            3H5|3H8|3HA|3J5|3JS|3V0|3V1|3X5|3UV|3X4|3X3|41E|410|\
            4PG|4PE|4PL|4F8|4FA|454|4VX|4PF|4PH|4F9|4FB|46P)
                echo "koreader-kindlepw2-latest-$KO_CHANNEL.zsync"
                ;;
            *)
                die "Unknown Kindle model code: $code"
                ;;
        esac
    fi
}

install_zenos_plugin() {
    plugins_dir="$USB_ROOT/koreader/plugins"
    zenos_zip="$1/zenos.koplugin.zip"

    have unzip || die "unzip is required to install ZenOS."
    mkdir -p "$plugins_dir" || die "Cannot create $plugins_dir."

    log "Downloading ZenOS..."
    download_to "$ZENOS_URL" "$zenos_zip" || die "Failed to download ZenOS."

    log "Installing ZenOS..."
    unzip -o "$zenos_zip" -d "$plugins_dir" >/dev/null || die "Failed to extract ZenOS."

    [ -d "$plugins_dir/zenos.koplugin" ] || die "ZenOS was not found after installation."
    log "Installed ZenOS."
}

# ZenPM asset names carry the version, so unlike ZENOS_URL there is no fixed
# latest/download name. Read the tag from the releases/latest redirect instead,
# parsing the Location header by hand because Kindle curl predates -w
# '%{redirect_url}'. HTTP/1.1 sends "Location", HTTP/2 sends "location".
# All Kindle KOReader builds above are 32-bit ARM, which the e-reader ZIP covers
# (hf and sf backends); ZenOS's own ZenPM installer picks the same asset there.
zenpm_asset_url() {
    latest=$(curl --silent --head --connect-timeout 15 --retry 2 "$ZENPM_RELEASES/latest" \
        | tr -d '\r' \
        | sed -n 's/^[Ll]ocation: *//p')

    case "$latest" in
        "$ZENPM_RELEASES"/tag/v*) ;;
        *) return 1 ;;
    esac

    tag=${latest##*/}
    echo "$ZENPM_RELEASES/download/$tag/ZenPM-koreader-ereader-${tag#v}.zip"
}

# Returns non-zero instead of dying: ZenPM is optional, and ZenOS can install it
# later from Extras > Install ZenPM.
install_zenpm_plugin() {
    plugins_dir="$USB_ROOT/koreader/plugins"
    zenpm_zip="$1/zenpm.koplugin.zip"
    zenpm_stage="$1/zenpm-stage"

    log "Finding latest ZenPM release..."
    zenpm_url=$(zenpm_asset_url) || return 1

    log "Downloading ZenPM..."
    download_to "$zenpm_url" "$zenpm_zip" || return 1

    log "Installing ZenPM..."
    mkdir -p "$zenpm_stage" "$plugins_dir" || return 1
    unzip -o "$zenpm_zip" -d "$zenpm_stage" >/dev/null || return 1
    [ -f "$zenpm_stage/zenpm.koplugin/_meta.lua" ] || return 1
    [ -f "$zenpm_stage/zenpm.koplugin/main.lua" ] || return 1

    rm -rf "$plugins_dir/zenpm.koplugin"
    mv "$zenpm_stage/zenpm.koplugin" "$plugins_dir/" || return 1
}

install_zen_userpatch() {
    # Pass "quiet" to install without touching the screen or log file. Used on
    # the fast path when KOReader is already installed, so a returning user just
    # sees KOReader open instead of the install splash.
    quiet="${1:-}"
    patches_dir="$USB_ROOT/koreader/patches"
    patch_file="$patches_dir/2-zen-ui-suppress-startup-alerts.lua"

    [ -f "$patch_file" ] && return

    mkdir -p "$patches_dir" || { [ "$quiet" = "quiet" ] && return 1; die "Cannot create $patches_dir."; }

    [ "$quiet" = "quiet" ] || log "Installing Zen UI userpatch to suppress startup alerts..."
    cat > "$patch_file" <<'EOF' || { [ "$quiet" = "quiet" ] && return 1; die "Failed to write Zen UI userpatch."; }
-- Zen UI - Surpress startup alerts
-- Suppresses KOReader first-run dialogs: the quickstart guide and the color
-- rendering popup. This is a priority-2 (late) userpatch so it runs after
-- G_reader_settings is loaded but before reader.lua evaluates the dialog
-- conditions. A priority-1 (early) patch runs too early -- G_reader_settings
-- is still nil at that point. Each key is only set when absent, so an existing
-- user choice is left untouched.
if G_reader_settings then
    if not G_reader_settings:has("quickstart_shown_version") then
        G_reader_settings:saveSetting("quickstart_shown_version", 2021070000)
    end
    -- The color popup only fires on color-screen devices, so only seed the
    -- key there; mirrors the Device:hasColorScreen() guard in reader.lua.
    if not G_reader_settings:has("color_rendering") then
        local Device = require("device")
        if Device:hasColorScreen() then
            G_reader_settings:makeTrue("color_rendering")
        end
    end
end
EOF
    [ "$quiet" = "quiet" ] || log "Installed Zen UI startup-alert userpatch."
}

install_latest_koreader() {
    [ -d "$USB_ROOT" ] || die "$USB_ROOT is not available."
    have curl || die "curl is required to find and download KOReader."

    tmp_dir="$USB_ROOT/.zenkoreader-install.$$"
    koreader_file="$tmp_dir/koreader.targz"

    mkdir -p "$tmp_dir" || die "Cannot create $tmp_dir."
    trap 'rm -rf "$tmp_dir"' EXIT INT TERM

    ota_zsync=$(kindle_ota_zsync)
    case "$ota_zsync" in
        *kindlehf*)
            log "Detected firmware above 5.16.2.1.1, choosing kindlehf binaries."
            ;;
        *kindle-legacy*)
            log "Detected keyboard Kindle, choosing legacy binaries."
            ;;
        *kindle-latest*)
            log "Detected K4, Kindle Touch, or original Paperwhite, choosing kindle binaries."
            ;;
        *)
            log "Detected Paperwhite 2 or newer touchscreen Kindle, choosing kindlepw2 binaries."
            ;;
    esac

    log "Finding latest KOReader $KO_CHANNEL release..."
    ota_filename=$(curl -s -r 0-150 "$OTA_SERVER$ota_zsync" | grep Filename | sed 's/Filename: //')
    [ -n "$ota_filename" ] || die "A KOReader $KO_CHANNEL release could not be found."

    log "Downloading $ota_filename..."
    download_to "$OTA_SERVER$ota_filename" "$koreader_file" || die "Failed to download $ota_filename."

    log "Installing KOReader into $USB_ROOT..."
    tar -xf "$koreader_file" -C "$USB_ROOT" || die "Failed to extract $ota_filename."

    [ -x "$KOREADER_SH" ] || chmod +x "$KOREADER_SH" 2>/dev/null || true
    [ -f "$KOREADER_SH" ] || die "KOReader launcher was not found after installation."

    log "Installed KOReader."
    install_zen_userpatch
    install_zenos_plugin "$tmp_dir"
    if install_zenpm_plugin "$tmp_dir"; then
        log "Installed ZenPM."
    else
        log "ZenPM could not be installed. Install it later from ZenOS: Extras > Install ZenPM."
    fi
}

# Decode the image from the Splash line at the end of this file. Not every Kindle has base64, KOReader always has luajit.
extract_splash() {
    rm -f "$USB_ROOT"/koreader/resources/zenos-splash-*
    sed -n 's/^# Splash: data:[^,]*,//p' "$0" | (cd "$USB_ROOT/koreader" && ./luajit -e '
        local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
        local out, acc, bits = {}, 0, 0
        for c in io.read("*a"):gmatch("[%w+/]") do
            acc, bits = acc * 64 + alphabet:find(c, 1, true) - 1, bits + 6
            if bits >= 8 then
                bits = bits - 8
                out[#out + 1] = string.char(math.floor(acc / 2 ^ bits))
                acc = acc % 2 ^ bits
            end
        end
        io.write(table.concat(out))
    ') > "$SPLASH_FILE.tmp" && mv "$SPLASH_FILE.tmp" "$SPLASH_FILE"
}

# Scale to fit and center on a cleared (white) screen, which blends into the image's background.
draw_splash() {
    "$FBINK" -q -c -g "file=$SPLASH_FILE,w=-2,halign=CENTER,valign=CENTER"
}

# Stopping the framework blanks the screen at some point, so draw again once it is down, and a last
# time as soon as KOReader's process appears: the blanking is over, and its first paint is still to come.
redraw_splash() {
    trap '' TERM
    until status lab126_gui | grep -q 'stop/waiting'; do
        # Give up once the launcher is gone, KOReader has returned by then.
        kill -0 $$ || return
        usleep 100000
    done
    draw_splash
    tries=0
    until pidof reader.lua; do
        tries=$((tries + 1))
        [ "$tries" -lt 50 ] && kill -0 $$ || return
        usleep 100000
    done
    draw_splash
}

show_splash() {
    [ -x "$FBINK" ] || return
    [ -s "$SPLASH_FILE" ] || extract_splash 2>/dev/null || return
    # Drop a copy that can't be drawn, so that the next launch decodes it again.
    draw_splash >/dev/null 2>&1 || { rm -f "$SPLASH_FILE"; return; }
    if [ -d /etc/upstart ]; then
        redraw_splash </dev/null >/dev/null 2>&1 &
    fi
}

launch_koreader() {
    # Framework shutdown can also send SIGTERM to this launcher.
    trap ':' TERM
    show_splash

    if [ -d "$USB_ROOT/extensions/kual" ]; then
        "$KOREADER_SH" --kual --framework_stop
    else
        "$KOREADER_SH" --framework_stop
    fi
    koreader_status=$?
    # Recover the Kindle UI if KOReader returned without starting it.
    if [ -d /etc/upstart ] && ! status lab126_gui | grep -q 'start/'; then
        (cd / && start lab126_gui)
    fi
    return "$koreader_status"
}

if [ -f "$KOREADER_SH" ]; then
    install_zen_userpatch quiet
    [ -x "$KOREADER_SH" ] || chmod +x "$KOREADER_SH" 2>/dev/null || true
    launch_koreader
    exit $?
fi

log "Starting ZenKOReader v$SCRIPT_VERSION."
install_latest_koreader

[ -x "$KOREADER_SH" ] || chmod +x "$KOREADER_SH" 2>/dev/null || true
launch_koreader
exit $?

# Splash: data:image/png;base64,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AEB4AAgPAAgPAAgPAAgPAAgPAAgPAAgPAAgPAAgPAAgPAOEBAOEBAOEBAOEBAOEBAOEBAOEBAOEBAOEBAOEBIDwAIDwAIDwAIDwAIDwAIDwAIDwAIDwAIDwAIDwAIDwAhAcAhAcAhAcAhAcAhAcAhAcAhAcAhAcAhAcAhAeA8ACA8ACA8ACA8ACA8ACA8ACA8ACA8ACA8ACA8AAQHgAQHgAQHgAQHgAQHgAQHgAQHgAQHgAQHgAQHgAQHgDCAwDCAwDCAwDCAwDCAwDCAwDCAwDCAwDCAwDCA0B4AEB4AEB4AEB4AEB4AEB4AEB4AEB4AEB4AEB4AAgPAAgPAAgPAAgPAAgPAAgPAAgPAAgPAAgPAAgPAAgPAOEBAOEBAOEBAOEBAOEBAOEBAOEBAOEBAOEBAOEBIDwAIDwAIDwAIDwAIDwAIDwAIDwAIDwAIDwAIDwAhAcAhAcAhAcAhAcAhAcAhAcAhAcAhAcAhAcAhAcAhAeA8ACA8ACA8ACA8ACA8ACA8ACA8ACA8ACA8ACA8AAQHgAQHgAQHgAQHgAQHgAQHgAQHgAQHgAQHgAQHgDCAwDCAwDCAwDCAwDCAwDCAwDCAwDCAwDCAwDCAwDCA0B4AEB4AEB4AEB4AEB4AEB4AEB4AEB4AEB4AEB4AAgPAAgPAAgPAAgPAAgPAAgPAAgPAAgPAAgPAAgPAOEBAOEBAOEBAOEBAOEBAOEBAOEBAOEBAOEBAOEBAOEBIDwAIDwAIDwAIDwAIDwAIDwAIDwAIDwAIDwAIDwAhAcAhAcAhAcAhAcAhAcAhAcAhAcAhAcAhAcAhAeA8ACA8ACA8ACA8ACA8ACA8ACA8ACA8ACA8ACA8AAQnksAgPAAgPAAgPAAgPAAgPAAgPAAgPAAgPAAgPAAgPAAEB4AEB4AEB4AEB4AEB4AEB4AEB4AEB4AEB4AEB4AwgMAwgMAwgMAwgMAwgMAwgMAwgMAwgMAwgMAwgNAeABAeABAeABAeABAeABAeABAeABAeABAeABAeABAeAAIDwAIDwAIDwAIDwAIDwAIDwAIDwAIDwAIDwAIDwDhAQDhAQDhAQDhAQDhAQDhAQDhAQDhAQDhAQDhASA8ACA8ACA8ACA8ACA8ACA8ACA8ACA8ACA8ACA8ACA8AIQHAIQHAIQHAIQHAIQHAIQHAIQHAIQHAIQHAIQHgPAAgPAAgPAAgPAAgPAAgPAAgPAAgPAAgPAAgPAAEB4AEB4AEB4AEB4AEB4AEB4AEB4AEB4AEB4AEB4AfPIfj/J8wBbZN+cAAAAASUVORK5CYII=
