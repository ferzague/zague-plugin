#!/bin/bash
# ZAGUE Plugin — Auto-install for macOS/Linux/WSL
# Usage: bash <(curl -s https://raw.githubusercontent.com/ferzague/zague-plugin/main/plugins/zague/hooks/install.sh)

set -e

BASE_URL="https://raw.githubusercontent.com/ferzague/zague-plugin/main/plugins/zague"
CLAUDE_DIR="$HOME/.claude"
COMMANDS_DIR="$CLAUDE_DIR/commands"
SETTINGS="$CLAUDE_DIR/settings.json"

echo "Installing ZAGUE v3.0 plugin..."

mkdir -p "$COMMANDS_DIR"

# Download skill files
curl -fsSL "$BASE_URL/skills/zague/SKILL.md"     -o "$COMMANDS_DIR/zague.md"
curl -fsSL "$BASE_URL/skills/arquiteto/SKILL.md" -o "$COMMANDS_DIR/arquiteto.md"
curl -fsSL "$BASE_URL/skills/caveman/SKILL.md"   -o "$COMMANDS_DIR/caveman.md"
curl -fsSL "$BASE_URL/skills/simplify/SKILL.md"  -o "$COMMANDS_DIR/simplify.md"
curl -fsSL "$BASE_URL/hooks/startup.py"          -o "$CLAUDE_DIR/startup.py"

echo "Skills installed: zague, arquiteto, caveman, simplify"

# Patch settings.json with SessionStart + UserPromptSubmit hooks
python3 - <<'EOF'
import json, os

settings_path = os.path.expanduser("~/.claude/settings.json")
startup_path  = os.path.expanduser("~/.claude/startup.py")

data = {}
if os.path.exists(settings_path):
    with open(settings_path) as f:
        try:
            data = json.load(f)
        except Exception:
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

# Create ZAGUE_AUDIT.md in current directory if it doesn't exist
if [ ! -f "ZAGUE_AUDIT.md" ]; then
    curl -fsSL "$BASE_URL/../../../ZAGUE_AUDIT.md.template" -o "ZAGUE_AUDIT.md" 2>/dev/null || cat > "ZAGUE_AUDIT.md" << 'AUDIT'
# ZAGUE Audit Log

> Mantido pelo protocolo /zague. Atualizar ao fim de cada tarefa.

---

## CORRIGIDO

| Data | Tarefa | Solucao | Arquivos Tocados |
|------|--------|---------|------------------|
| -    | -      | -       | -                |

---

## PENDENTE

| Data | Tarefa | Bloqueio |
|------|--------|----------|
| -    | -      | -        |

---

## ERROS CONHECIDOS

| Data | Erro | Contexto | Status |
|------|------|----------|--------|
| -    | -    | -        | -      |
AUDIT
    echo "ZAGUE_AUDIT.md created in current directory."
fi

# Verify installation
echo ""
echo "Verifying installation..."
ERRORS=0
for f in "$COMMANDS_DIR/zague.md" "$COMMANDS_DIR/arquiteto.md" "$COMMANDS_DIR/caveman.md" "$COMMANDS_DIR/simplify.md" "$CLAUDE_DIR/startup.py"; do
    if [ -f "$f" ]; then
        echo "  [OK] $f"
    else
        echo "  [FAIL] $f — not found"
        ERRORS=$((ERRORS + 1))
    fi
done

echo ""
if [ "$ERRORS" -eq 0 ]; then
    echo "ZAGUE v3.0 installed successfully!"
    echo "Restart Claude Code to activate."
    echo ""
    echo "Skills: /zague | /arquiteto | /caveman"
else
    echo "Installation completed with $ERRORS error(s). Check output above."
    exit 1
fi
