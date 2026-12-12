#!/system/bin/sh
# SessionStart hook: rebuild the memory index so briefs stay fresh.
# Cross-platform shim — works on Android/Linux and desktop shells.
set -u
if [ "${1:-}" = "session-start" ]; then
  python3 "${CLAUDE_PLUGIN_ROOT}/scripts/build-index.py" \
    --workspace . \
    --memories "${CLAUDE_PLUGIN_ROOT}/memories.json" >/dev/null 2>&1 || true
fi
exit 0
