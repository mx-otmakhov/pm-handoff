#!/bin/bash
# Installs pm-handoff autopush as a macOS background job (launchd): runs every 10 minutes.
# RunAtLoad false: we trigger the first background run explicitly (launchctl kickstart) to verify permissions, then --now prints per-project status.
# Run on Mac: bash "<projects folder>/_me/bin/install-autopush-mac.sh"
# Uninstall: launchctl bootout gui/$(id -u)/com.pm-handoff.autopush; rm ~/Library/LaunchAgents/com.pm-handoff.autopush.plist
set -e
[ "$(uname)" = "Darwin" ] || { echo "This installer is for macOS only."; exit 1; }
HERE="$(cd "$(dirname "$0")" && pwd)"
[ -f "$HERE/autopush.sh" ] || { echo "autopush.sh not found next to this script — copy it into $HERE"; exit 1; }
chmod +x "$HERE/autopush.sh"
LOGS="$(dirname "$HERE")/logs"
mkdir -p "$LOGS"
# plist paths are XML: escape & < > in folder names
xml() { printf '%s' "$1" | sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g'; }
XHERE="$(xml "$HERE")"; XLOGS="$(xml "$LOGS")"

LABEL="com.pm-handoff.autopush"
PLIST="$HOME/Library/LaunchAgents/$LABEL.plist"
mkdir -p "$HOME/Library/LaunchAgents"
cat > "$PLIST" <<PLISTEOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>$LABEL</string>
  <key>ProgramArguments</key>
  <array>
    <string>/bin/bash</string>
    <string>$XHERE/autopush.sh</string>
  </array>
  <key>StartInterval</key>
  <integer>600</integer>
  <key>RunAtLoad</key>
  <false/>
  <key>StandardOutPath</key>
  <string>$XLOGS/launchd.out.log</string>
  <key>StandardErrorPath</key>
  <string>$XLOGS/launchd.err.log</string>
</dict>
</plist>
PLISTEOF

launchctl bootout "gui/$(id -u)/$LABEL" 2>/dev/null || true
for i in 1 2 3 4 5; do
  launchctl print "gui/$(id -u)/$LABEL" >/dev/null 2>&1 || break
  sleep 1
done
if ! launchctl bootstrap "gui/$(id -u)" "$PLIST"; then
  sleep 2
  launchctl bootstrap "gui/$(id -u)" "$PLIST"
fi
if launchctl print "gui/$(id -u)/$LABEL" >/dev/null 2>&1; then
  echo "autopush installed: runs every 10 minutes. Log: $LOGS/autopush.log"
else
  echo "Failed to start background job $LABEL"; exit 1
fi

# verify inside the real launchd environment (it has different macOS permissions than Terminal)
: > "$LOGS/launchd.err.log"
rm -f "$LOGS/.last_run"
launchctl kickstart "gui/$(id -u)/$LABEL"
for i in $(seq 1 10); do [ -f "$LOGS/.last_run" ] && break; sleep 2; done   # wait for start
for i in $(seq 1 30); do [ -d "$LOGS/autopush.lock" ] || break; sleep 2; done # wait for finish
if [ ! -f "$LOGS/.last_run" ]; then
  echo "WARNING: background job could not start (macOS blocked access to the folder)."
  echo "This usually happens if your projects folder is in Documents, Desktop, or cloud storage — move it to ~/Projects."
elif [ -s "$LOGS/launchd.err.log" ]; then
  echo "WARNING: background job ran with an error:"
  tail -5 "$LOGS/launchd.err.log"
  echo "If you see 'Operation not permitted' — your projects folder is in Documents, Desktop, or cloud storage; move it to ~/Projects."
else
  echo "Background job ran without errors."
fi
echo "Projects now:"
bash "$HERE/autopush.sh" --now
