@echo off
REM SessionStart hook: rebuild the memory index so briefs stay fresh.
REM Mirrors the superpowers pattern (hooks.json invokes this shim).
setlocal
if "%1"=="session-start" (
  python "%CLAUDE_PLUGIN_ROOT%\scripts\build-index.py" --workspace . --memories "%CLAUDE_PLUGIN_ROOT%\memories.json" 2>nul
)
exit /b 0
