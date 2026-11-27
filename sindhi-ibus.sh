#!/usr/bin/env bash
# Sindhi keyboards for IBus / m17n - install, re-apply and undo
#   bash sindhi-ibus.sh install     first-time setup, or re-apply after an ibus-m17n update
#   bash sindhi-ibus.sh uninstall   remove everything this script added
#   bash sindhi-ibus.sh status      show what is installed
# Keep the .mim files in the same folder as this script.
set -euo pipefail

# name | name shown in the input menu | symbol shown in the top bar
LAYOUTS=(
  "mb-sindhi|M.B. Sindhi|snd"
  "sla-sindhi|SLA Sindhi|snd"
)

CONF="${IBUS_M17N_CONF:-/usr/share/ibus-m17n/default.xml}"
USER_DIR="$HOME/.m17n.d"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SUDO=""
if [ ! -w "$CONF" ] && [ "$(id -u)" -ne 0 ]; then SUDO="sudo"; fi

restart_ibus() { if command -v ibus >/dev/null 2>&1; then ibus restart || true; fi; }
has_entry() { grep -q "<name>m17n:sd:$1</name>" "$CONF"; }

install_all() {
    if [ -z "${NO_APT:-}" ] && ! dpkg -s ibus-m17n >/dev/null 2>&1; then
        echo "[1/4] Installing ibus, ibus-m17n, m17n-db ..."
        sudo apt install -y ibus ibus-m17n m17n-db
    else
        echo "[1/4] Packages already installed."
    fi
    mkdir -p "$USER_DIR"
    if [ ! -f "$CONF.bak" ]; then
        echo "[2/4] Backing up $CONF to $CONF.bak ..."
        $SUDO cp "$CONF" "$CONF.bak"
    else
        echo "[2/4] Backup already exists ($CONF.bak)."
    fi
    for item in "${LAYOUTS[@]}"; do
        IFS='|' read -r name longname symbol <<< "$item"
        f="$SCRIPT_DIR/sd-$name.mim"
        if [ ! -f "$f" ]; then echo "ERROR: $f not found. Put it next to this script." >&2; exit 1; fi
        echo "[3/4] $longname: copying layout and setting name/symbol ..."
        cp "$f" "$USER_DIR/sd-$name.mim"
        if has_entry "$name"; then
            $SUDO sed -i "/<name>m17n:sd:${name}<\/name>/,/<\/engine>/ {
                s#<longname>[^<]*</longname>#<longname>${longname}</longname>#
                s#<symbol>[^<]*</symbol>#<symbol>${symbol}</symbol>#
            }" "$CONF"
        else
            $SUDO sed -i "s#</engines>#  <engine>\n    <name>m17n:sd:${name}</name>\n    <longname>${longname}</longname>\n    <symbol>${symbol}</symbol>\n  </engine>\n</engines>#" "$CONF"
        fi
    done
    echo "[4/4] Restarting IBus ..."
    restart_ibus
    echo
    echo "Done. Add the keyboards in Settings -> Keyboard -> Input Sources -> +"
    echo "  -> Sindhi -> 'M.B. Sindhi' or 'SLA Sindhi'  (if not listed, log out and in once)."
}

uninstall_all() {
    for item in "${LAYOUTS[@]}"; do
        IFS='|' read -r name longname symbol <<< "$item"
        echo "Removing $longname ..."
        if has_entry "$name"; then
            $SUDO python3 - "$CONF" "m17n:sd:$name" <<'PY'
import re, sys
path, engine = sys.argv[1], sys.argv[2]
text = open(path, encoding="utf-8").read()
pattern = r"[ \t]*<engine>\s*<name>" + re.escape(engine) + r"</name>.*?</engine>\n?"
open(path, "w", encoding="utf-8").write(re.sub(pattern, "", text, count=1, flags=re.S))
PY
        fi
        rm -f "$USER_DIR/sd-$name.mim"
    done
    restart_ibus
    echo "Done. Also remove the sources in Settings -> Keyboard -> Input Sources."
    echo "The backup $CONF.bak was left in place."
}

show_status() {
    for item in "${LAYOUTS[@]}"; do
        IFS='|' read -r name longname symbol <<< "$item"
        echo "== $longname"
        echo "Layout file : $( [ -f "$USER_DIR/sd-$name.mim" ] && echo installed || echo missing )"
        if has_entry "$name"; then echo "Engine entry: present"; grep -A3 "<name>m17n:sd:${name}</name>" "$CONF"
        else echo "Engine entry: missing (run: $0 install)"; fi
    done
}

case "${1:-}" in
    install)   install_all ;;
    uninstall) uninstall_all ;;
    status)    show_status ;;
    *) echo "Usage: $0 {install|uninstall|status}" >&2; exit 1 ;;
esac
