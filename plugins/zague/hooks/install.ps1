# ZAGUE Plugin — Auto-install for Windows PowerShell
# Usage: irm https://raw.githubusercontent.com/ferzague/zague-plugin/main/plugins/zague/hooks/install.ps1 | iex

$ErrorActionPreference = "Stop"

$ClaudeDir   = "$env:USERPROFILE\.claude"
$CommandsDir = "$ClaudeDir\commands"
$SettingsFile = "$ClaudeDir\settings.json"
$ScriptDir   = Split-Path -Parent $MyInvocation.MyCommand.Path
$PluginDir   = Split-Path -Parent $ScriptDir

Write-Host "Installing ZAGUE v3.0 plugin..." -ForegroundColor Cyan

New-Item -ItemType Directory -Force -Path $CommandsDir | Out-Null

# Copy skill files
Copy-Item "$PluginDir\skills\zague\SKILL.md"     "$CommandsDir\zague.md"     -Force
Copy-Item "$PluginDir\skills\arquiteto\SKILL.md" "$CommandsDir\arquiteto.md" -Force
Copy-Item "$PluginDir\skills\caveman\SKILL.md"   "$CommandsDir\caveman.md"   -Force
Copy-Item "$PluginDir\hooks\startup.py"          "$ClaudeDir\startup.py"     -Force

Write-Host "Skills installed: zague, arquiteto, caveman" -ForegroundColor Green

# Patch settings.json
$patchScript = @"
import json, os

settings_path = os.path.join(os.environ['USERPROFILE'], '.claude', 'settings.json')
startup_path  = os.path.join(os.environ['USERPROFILE'], '.claude', 'startup.py').replace('\\\\', '/')

data = {}
if os.path.exists(settings_path):
    with open(settings_path) as f:
        try: data = json.load(f)
        except: data = {}

data.setdefault('hooks', {})
data['hooks']['SessionStart'] = [{
    'hooks': [{
        'type': 'command',
        'command': f'python \"{startup_path}\" 2>/dev/null',
        'statusMessage': 'ZAGUE v3.0 carregado'
    }]
}]

with open(settings_path, 'w') as f:
    json.dump(data, f, indent=2)
print('settings.json updated.')
"@

python -c $patchScript

Write-Host ""
Write-Host "ZAGUE v3.0 installed!" -ForegroundColor Green
Write-Host "Restart Claude Code to activate." -ForegroundColor Yellow
Write-Host ""
Write-Host "Skills: /zague | /arquiteto | /caveman"
