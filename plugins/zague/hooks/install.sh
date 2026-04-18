#!/bin/bash
# ZAGUE Plugin — Auto-install hook for macOS/Linux/WSL
# Usage: bash <(curl -s https://raw.githubusercontent.com/ferzague/zague-plugin/main/plugins/zague/hooks/install.sh)

set -e

CLAUDE_DIR="$HOME/.claude"
COMMANDS_DIR="$CLAUDE_DIR/commands"
SETTINGS="$CLAUDE_DIR/settings.json"

echo "Installing ZAGUE v3.0 plugin..."

mkdir -p "$COMMANDS_DIR"

# Copy skill files
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_DIR="$(dirname "$SCRIPT_DIR")"

cp "$PLUGIN_DIR/skills/zague/SKILL.md"     "$COMMANDS_DIR/zague.md"
cp "$PLUGIN_DIR/skills/arquiteto/SKILL.md" "$COMMANDS_DIR/arquiteto.md"
cp "$PLUGIN_DIR/skills/caveman/SKILL.md"   "$COMMANDS_DIR/caveman.md"
cp "$PLUGIN_DIR/hooks/startup.py"          "$CLAUDE_DIR/startup.py"

echo "Skills installed: zague, arquiteto, caveman"

# Patch settings.json with SessionStart hook
python3 - <<'EOF'
import json, os, sys

settings_path = os.path.expanduser("~/.claude/settings.json")
startup_path  = os.path.expanduser("~/.claude/startup.py")

data = {}
if os.path.exists(settings_path):
    with open(settings_path) as f:
        try:
            data = json.load(f)
        except:
            data = {}

data.setdefault("hooks", {})
data["hooks"]["SessionStart"] = [
    {
        "hooks": [
            {
                "type": "command",
                "command": f'python3 "{startup_path}" 2>/dev/null || python "{startup_path}"',
                "statusMessage": "ZAGUE v3.0 carregado"
            }
        ]
    }
]
data["hooks"].setdefault("UserPromptSubmit", [
    {
        "hooks": [
            {
                "type": "command",
                "command": "echo '{\"hookSpecificOutput\":{\"hookEventName\":\"UserPromptSubmit\",\"additionalContext\":\"[Z] ZAGUE v3.0: Gate obrigatorio | /zague antes de toda tarefa | /arquiteto para features | Loop = PARAR + notificar\"}}'"
            }
        ]
    }
])

with open(settings_path, "w") as f:
    json.dump(data, f, indent=2)

print("settings.json updated.")
EOF

echo ""
echo "ZAGUE v3.0 installed successfully!"
echo "Restart Claude Code to activate."
echo ""
echo "Skills available:"
echo "  /zague      — Engineering protocol + approval gate"
echo "  /arquiteto  — Architecture + ADR + 8-phase dev"
echo "  /caveman    — Token compression (65-75%)"
