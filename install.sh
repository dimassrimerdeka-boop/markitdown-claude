#!/bin/bash
# markitdown-claude installer for macOS / Linux

set -e

echo "markitdown-claude installer"
echo "==========================="

# Step 1: Install
echo ""
echo "[1/3] Installing markitdown-mcp via pip..."
pip install markitdown-mcp

CMD=$(which markitdown-mcp 2>/dev/null || echo "")
if [ -z "$CMD" ]; then
  echo "markitdown-mcp not found in PATH. Try: pip3 install markitdown-mcp"
  exit 1
fi
echo "  Found: $CMD"

# Step 2: Locate config
echo ""
echo "[2/3] Locating Claude Desktop config..."

if [[ "$OSTYPE" == "darwin"* ]]; then
  CONFIG_DIR="$HOME/Library/Application Support/Claude"
else
  CONFIG_DIR="$HOME/.config/Claude"
fi

CONFIG_FILE="$CONFIG_DIR/claude_desktop_config.json"

if [ ! -f "$CONFIG_FILE" ]; then
  echo "  Config not found. Creating: $CONFIG_FILE"
  mkdir -p "$CONFIG_DIR"
  echo '{"mcpServers":{}}' > "$CONFIG_FILE"
fi

# Step 3: Patch config using python (cross-platform JSON edit)
echo ""
echo "[3/3] Adding markitdown to MCP servers config..."

python3 - <<EOF
import json, sys

config_path = "$CONFIG_FILE"
cmd = "$CMD"

with open(config_path, "r") as f:
    config = json.load(f)

if "mcpServers" not in config:
    config["mcpServers"] = {}

config["mcpServers"]["markitdown"] = {
    "command": cmd,
    "args": []
}

with open(config_path, "w") as f:
    json.dump(config, f, indent=2)

print(f"  Config updated: {config_path}")
EOF

echo ""
echo "Done! Restart Claude Desktop completely to apply changes."
echo "Then try: 'Convert this file: file:///path/to/your/file.pdf'"
