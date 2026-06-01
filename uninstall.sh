#!/usr/bin/env bash
set -euo pipefail

BIN_TARGET="$HOME/.local/bin/_cdx"
BASHRC="$HOME/.bashrc"

# Remove symlink or file
if [ -L "$BIN_TARGET" ] || [ -f "$BIN_TARGET" ]; then
    rm -f "$BIN_TARGET"
    echo "Removed: $BIN_TARGET"
else
    echo "Not found: $BIN_TARGET"
fi

# Remove cdx block from .bashrc
python3 - <<'PYEOF'
import re, os
bashrc = os.path.expanduser("~/.bashrc")
with open(bashrc) as f:
    content = f.read()
updated = re.sub(r'\n# cdx:begin\n.*?# cdx:end\n', '\n', content, flags=re.DOTALL)
if updated != content:
    with open(bashrc, 'w') as f:
        f.write(updated)
    print("Removed cdx from ~/.bashrc")
else:
    print("cdx block not found in ~/.bashrc")
PYEOF

echo ""
echo "Run:  source $BASHRC"
