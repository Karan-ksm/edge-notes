#!/bin/bash
# Starts Edge Notes using the environment created by setup.sh.
cd "$(dirname "${BASH_SOURCE[0]}")"
if [[ ! -x .venv/bin/python ]]; then
  echo "Run ./setup.sh first." >&2
  exit 1
fi
# Qt skips files with the macOS "hidden" flag, so it can't find its cocoa plugin.
chflags -R nohidden .venv 2>/dev/null
exec .venv/bin/python edge_notes.py "$@"
