# markitdown-claude installer for Windows
# Installs markitdown-mcp and patches Claude Desktop config automatically

$ErrorActionPreference = "Stop"

Write-Host "markitdown-claude installer" -ForegroundColor Cyan
Write-Host "===========================" -ForegroundColor Cyan

# Step 1: Install markitdown-mcp
Write-Host "`n[1/3] Installing markitdown-mcp via pip..." -ForegroundColor Yellow
pip install markitdown-mcp
if (-not $?) { Write-Error "pip install failed. Make sure Python is installed."; exit 1 }

# Find the installed binary
$cmd = (Get-Command markitdown-mcp -ErrorAction SilentlyContinue).Source
if (-not $cmd) {
    Write-Error "markitdown-mcp not found in PATH after install. Check your Python Scripts directory."
    exit 1
}
Write-Host "  Found: $cmd" -ForegroundColor Green

# Step 2: Locate Claude Desktop config
Write-Host "`n[2/3] Locating Claude Desktop config..." -ForegroundColor Yellow
$configPath = "$env:APPDATA\Claude\claude_desktop_config.json"

if (-not (Test-Path $configPath)) {
    Write-Host "  Config not found. Creating new one at: $configPath" -ForegroundColor Yellow
    New-Item -ItemType Directory -Force -Path (Split-Path $configPath) | Out-Null
    '{"mcpServers":{}}' | Out-File -Encoding utf8 $configPath
}

# Step 3: Patch config
Write-Host "`n[3/3] Adding markitdown to MCP servers config..." -ForegroundColor Yellow
$config = Get-Content $configPath -Raw | ConvertFrom-Json

if (-not $config.mcpServers) {
    $config | Add-Member -MemberType NoteProperty -Name "mcpServers" -Value ([PSCustomObject]@{})
}

$markitdownEntry = [PSCustomObject]@{
    command = $cmd
    args    = @()
}

$config.mcpServers | Add-Member -MemberType NoteProperty -Name "markitdown" -Value $markitdownEntry -Force

$config | ConvertTo-Json -Depth 10 | Out-File -Encoding utf8 $configPath
Write-Host "  Config updated: $configPath" -ForegroundColor Green

# Done
Write-Host "`nDone! Restart Claude Desktop completely to apply changes." -ForegroundColor Cyan
Write-Host "Then try: 'Convert this file: file:///C:/path/to/your/file.pdf'" -ForegroundColor Cyan
