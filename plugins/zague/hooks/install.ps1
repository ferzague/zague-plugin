# ZAGUE Plugin — Auto-install for Windows PowerShell
# Usage: irm https://raw.githubusercontent.com/ferzague/zague-plugin/main/plugins/zague/hooks/install.ps1 | iex

$ErrorActionPreference = "Stop"

$BaseUrl     = "https://raw.githubusercontent.com/ferzague/zague-plugin/main/plugins/zague"
$ClaudeDir   = "$env:USERPROFILE\.claude"
$CommandsDir = "$ClaudeDir\commands"
$SettingsFile = "$ClaudeDir\settings.json"

Write-Host "Installing ZAGUE v3.0 plugin..." -ForegroundColor Cyan

New-Item -ItemType Directory -Force -Path $CommandsDir | Out-Null

# Download skill files
$files = @{
    "skills/zague/SKILL.md"     = "$CommandsDir\zague.md"
    "skills/arquiteto/SKILL.md" = "$CommandsDir\arquiteto.md"
    "skills/caveman/SKILL.md"   = "$CommandsDir\caveman.md"
    "skills/simplify/SKILL.md"  = "$CommandsDir\simplify.md"
    "hooks/startup.py"          = "$ClaudeDir\startup.py"
}

foreach ($src in $files.Keys) {
    $dest = $files[$src]
    Invoke-WebRequest -Uri "$BaseUrl/$src" -OutFile $dest -UseBasicParsing
}

Write-Host "Skills installed: zague, arquiteto, caveman, simplify" -ForegroundColor Green

# Patch settings.json
$startupPath = "$ClaudeDir\startup.py" -replace '\\', '/'

$patchScript = @"
import json, os

settings_path = os.path.join(os.environ['USERPROFILE'], '.claude', 'settings.json')
startup_path  = r'$startupPath'

data = {}
if os.path.exists(settings_path):
    with open(settings_path) as f:
        try: data = json.load(f)
        except Exception: data = {}

data.setdefault('hooks', {})
data['hooks']['SessionStart'] = [{
    'hooks': [{
        'type': 'command',
        'command': f'python "{startup_path}"',
        'statusMessage': 'ZAGUE v3.0 carregado'
    }]
}]
data['hooks'].setdefault('UserPromptSubmit', [{
    'hooks': [{
        'type': 'command',
        'command': 'echo {\"hookSpecificOutput\":{\"hookEventName\":\"UserPromptSubmit\",\"additionalContext\":\"[Z] ZAGUE v3.0: Gate obrigatorio | /zague antes de toda tarefa | /arquiteto para features | Loop = PARAR + notificar\"}}'
    }]
}])

with open(settings_path, 'w') as f:
    json.dump(data, f, indent=2)
print('settings.json updated.')
"@

# Detect Python
$pythonCmd = $null
foreach ($cmd in @("python3", "python", "py")) {
    try {
        $ver = & $cmd --version 2>&1
        if ($ver -match "Python 3") { $pythonCmd = $cmd; break }
    } catch { }
}

if (-not $pythonCmd) {
    Write-Host "ERROR: Python 3 not found. Install from https://python.org and re-run." -ForegroundColor Red
    exit 1
}

& $pythonCmd -c $patchScript

# Create ZAGUE_AUDIT.md in current directory if missing
$auditFile = "ZAGUE_AUDIT.md"
if (-not (Test-Path $auditFile)) {
    @"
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
"@ | Set-Content $auditFile -Encoding UTF8
    Write-Host "ZAGUE_AUDIT.md created in current directory." -ForegroundColor Green
}

# Verify installation
Write-Host ""
Write-Host "Verifying installation..." -ForegroundColor Cyan
$errors = 0
$checkFiles = @(
    "$CommandsDir\zague.md",
    "$CommandsDir\arquiteto.md",
    "$CommandsDir\caveman.md",
    "$CommandsDir\simplify.md",
    "$ClaudeDir\startup.py"
)
foreach ($f in $checkFiles) {
    if (Test-Path $f) {
        Write-Host "  [OK] $f" -ForegroundColor Green
    } else {
        Write-Host "  [FAIL] $f — not found" -ForegroundColor Red
        $errors++
    }
}

Write-Host ""
if ($errors -eq 0) {
    Write-Host "ZAGUE v3.0 installed successfully!" -ForegroundColor Green
    Write-Host "Restart Claude Code to activate." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Skills: /zague | /arquiteto | /caveman"
} else {
    Write-Host "Installation completed with $errors error(s). Check output above." -ForegroundColor Red
    exit 1
}
