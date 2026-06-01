#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_TARGET="$HOME/.local/bin/_cdx"
BASHRC="$HOME/.bashrc"

# Install Python script as symlink
mkdir -p "$HOME/.local/bin"
ln -sf "$REPO_DIR/_cdx" "$BIN_TARGET"
echo "Installed: $BIN_TARGET -> $REPO_DIR/_cdx"

# Remove any existing cdx integration from .bashrc
python3 - <<'PYEOF'
import re, os
bashrc = os.path.expanduser("~/.bashrc")
with open(bashrc) as f:
    content = f.read()
# Remove marked block
content = re.sub(r'\n# cdx:begin\n.*?# cdx:end\n', '\n', content, flags=re.DOTALL)
# Remove old unmarked block (legacy)
content = re.sub(r'\n# cdx — interactive directory picker for ~/Projects\ncdx\(\) \{.*?^\}\n', '\n', content, flags=re.DOTALL | re.MULTILINE)
# Remove stray source line
content = re.sub(r'\nsource [^\n]+cdx\.bash\n', '\n', content)
with open(bashrc, 'w') as f:
    f.write(content)
PYEOF

# Add new block with markers
REPO_DIR_ESC="$REPO_DIR"
cat >> "$BASHRC" << BASHEOF

# cdx:begin
source "$REPO_DIR_ESC/cdx.bash"
# cdx:end
BASHEOF

echo "Added cdx to $BASHRC"
echo ""
echo "Run:  source $BASHRC"
