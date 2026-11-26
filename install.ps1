param(
    [ValidateSet("Global", "Local")]
    [string]$Scope = "Global",
    [string]$TargetDir = "."
)

$ErrorActionPreference = "Stop"

Write-Host "=== Antigravity Dev Kit - Instalador ($Scope) ===" -ForegroundColor Cyan

# 1. Instalar uv se nao estiver presente
$localBin = Join-Path $HOME ".local\bin"
if (-not (Get-Command uv -ErrorAction SilentlyContinue) -and -not (Test-Path (Join-Path $localBin "uv.exe"))) {
    Write-Host "[1/5] Instalando uv..." -ForegroundColor Yellow
    powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
} else {
    Write-Host "[1/5] uv ja instalado." -ForegroundColor Green
}

if ($env:PATH -notlike "*$localBin*") {
    $env:PATH = "$localBin;" + $env:PATH
}
uv tool update-shell | Out-Null

# 2. Instalar Agent Reach (somente via GitHub Release oficial; nunca PyPI)
Write-Host "[2/5] Instalando/atualizando Agent Reach via GitHub..." -ForegroundColor Yellow
uv tool install --upgrade https://github.com/Panniantong/Agent-Reach/releases/latest/download/agent-reach.zip
agent-reach setup

# 3. Instalar NVIDIA SkillSpector com suporte a MCP (Python 3.12 ou 3.13)
Write-Host "[3/5] Instalando/atualizando NVIDIA SkillSpector (skillspector[mcp])..." -ForegroundColor Yellow
$pyVersion = "3.12"
try {
    $pyOut = & python --version 2>&1
    if ($pyOut -match "3\.13") { $pyVersion = "3.13" }
} catch {}
uv tool install --upgrade --python $pyVersion "skillspector[mcp] @ git+https://github.com/NVIDIA/skillspector.git"

# 4. Definir destino Global (~/.gemini/config) ou Local (<projeto>/.agents)
if ($Scope -eq "Global") {
    $configRoot = Join-Path $HOME ".gemini\config"
} else {
    $resolvedTarget = (Resolve-Path $TargetDir).Path
    $configRoot = Join-Path $resolvedTarget ".agents"
}

$rulesTarget = Join-Path $configRoot "rules"
$skillsTarget = Join-Path $configRoot "skills"

Write-Host "[4/5] Copiando rules e skills para $configRoot ..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path $rulesTarget | Out-Null
New-Item -ItemType Directory -Force -Path $skillsTarget | Out-Null

Copy-Item -Path (Join-Path $PSScriptRoot "rules\*") -Destination $rulesTarget -Recurse -Force
Copy-Item -Path (Join-Path $PSScriptRoot "skills\*") -Destination $skillsTarget -Recurse -Force

# 5. Vincular skill agent-reach no destino selecionado
Write-Host "[5/5] Vinculando skill agent-reach em $skillsTarget ..." -ForegroundColor Yellow
agent-reach skill link "$skillsTarget"

Write-Host ""
Write-Host "Instalacao ($Scope) concluida com sucesso!" -ForegroundColor Green
Write-Host "CLIs globais ativos:" -ForegroundColor Cyan
uv tool list
Write-Host ""
Write-Host "Abra uma nova conversa no Antigravity para carregar as rules e skills em $configRoot." -ForegroundColor Cyan
