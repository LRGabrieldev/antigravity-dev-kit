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
    Write-Host "[1/6] Instalando uv..." -ForegroundColor Yellow
    powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
} else {
    Write-Host "[1/6] uv ja instalado." -ForegroundColor Green
}

if ($env:PATH -notlike "*$localBin*") {
    $env:PATH = "$localBin;" + $env:PATH
}
uv tool update-shell | Out-Null

# 2. Instalar Agent Reach (somente via GitHub Release oficial; nunca PyPI)
Write-Host "[2/6] Instalando/atualizando Agent Reach via GitHub..." -ForegroundColor Yellow
uv tool install --upgrade https://github.com/Panniantong/Agent-Reach/releases/latest/download/agent-reach.zip
agent-reach setup

# 3. Instalar NVIDIA SkillSpector com suporte a MCP (Python 3.12 ou 3.13)
Write-Host "[3/6] Instalando/atualizando NVIDIA SkillSpector (skillspector[mcp])..." -ForegroundColor Yellow
$pyVersion = "3.12"
try {
    $pyOut = & python --version 2>&1
    if ($pyOut -match "3\.13") { $pyVersion = "3.13" }
} catch {}
uv tool install --upgrade --python $pyVersion "skillspector[mcp] @ git+https://github.com/NVIDIA/skillspector.git"

# 4. Instalar CLI global do shadcn (suporte ao registry @canvas-ui e servidor MCP)
Write-Host "[4/6] Instalando CLI global shadcn@4.23.1 (Canvas UI / MCP)..." -ForegroundColor Yellow
if (Get-Command npm -ErrorAction SilentlyContinue) {
    npm install -g shadcn@4.23.1
} else {
    Write-Host "  Aviso: npm nao encontrado no PATH. Instale Node.js 20+ e rode 'npm install -g shadcn@4.23.1' para habilitar Canvas UI e MCP." -ForegroundColor DarkYellow
}

# 5. Definir destino Global (~/.gemini/config) ou Local (<projeto>/.agents) e copiar rules/skills
if ($Scope -eq "Global") {
    $configRoot = Join-Path $HOME ".gemini\config"
} else {
    $resolvedTarget = (Resolve-Path $TargetDir).Path
    $configRoot = Join-Path $resolvedTarget ".agents"
}

$rulesTarget = Join-Path $configRoot "rules"
$skillsTarget = Join-Path $configRoot "skills"

Write-Host "[5/6] Copiando rules e skills (project-blueprint, skill-inspector, canvas-ui) para $configRoot ..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path $rulesTarget | Out-Null
New-Item -ItemType Directory -Force -Path $skillsTarget | Out-Null

Copy-Item -Path (Join-Path $PSScriptRoot "rules\*") -Destination $rulesTarget -Recurse -Force
Copy-Item -Path (Join-Path $PSScriptRoot "skills\*") -Destination $skillsTarget -Recurse -Force
agent-reach skill link "$skillsTarget"

# 6. Configurar servidor MCP global do shadcn (somente no escopo Global)
if ($Scope -eq "Global") {
    $mcpPath = Join-Path $configRoot "mcp_config.json"
    Write-Host "[6/6] Configurando servidor MCP 'shadcn' em $mcpPath ..." -ForegroundColor Yellow

    $mcpObj = [ordered]@{ mcpServers = [ordered]@{} }
    if ((Test-Path $mcpPath) -and ((Get-Item $mcpPath).Length -gt 0)) {
        try {
            $existing = Get-Content $mcpPath -Raw | ConvertFrom-Json
            if ($existing.mcpServers) {
                foreach ($prop in $existing.mcpServers.PSObject.Properties) {
                    $mcpObj.mcpServers[$prop.Name] = $prop.Value
                }
            }
        } catch {
            Write-Host "  Aviso: mcp_config.json existente nao era JSON valido; criando estrutura nova." -ForegroundColor DarkYellow
        }
    }

    if (-not $mcpObj.mcpServers.Contains("shadcn")) {
        $mcpObj.mcpServers["shadcn"] = [ordered]@{
            command = "cmd"
            args    = @("/c", "shadcn", "mcp")
        }
        $jsonOut = $mcpObj | ConvertTo-Json -Depth 10
        [IO.File]::WriteAllText($mcpPath, $jsonOut + "`n")
        Write-Host "  Servidor MCP 'shadcn' adicionado em $mcpPath." -ForegroundColor Green
    } else {
        Write-Host "  Servidor MCP 'shadcn' ja estava configurado em $mcpPath." -ForegroundColor Green
    }
} else {
    Write-Host "[6/6] Escopo Local concluido. Para usar Canvas UI neste projeto, adicione '@canvas-ui' em components.json." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Instalacao ($Scope) concluida com sucesso!" -ForegroundColor Green
Write-Host "CLIs globais ativos:" -ForegroundColor Cyan
uv tool list
if (Get-Command shadcn -ErrorAction SilentlyContinue) {
    Write-Host ("shadcn v" + (shadcn --version)) -ForegroundColor Cyan
}
Write-Host ""
Write-Host "Abra uma nova conversa no Antigravity para carregar as rules, skills e o servidor MCP em $configRoot." -ForegroundColor Cyan
