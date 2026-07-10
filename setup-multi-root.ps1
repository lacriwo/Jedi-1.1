# Local setup: jedi-1.1 + itagency-workspace (multi-root)
# Run from Jedi-1.1 folder: .\setup-multi-root.ps1

$ErrorActionPreference = "Stop"

$JediPath = "C:\Users\lacri\Documents\Jedi-1.1"
$WorkspacePath = "C:\Users\lacri\Documents\itagency-workspace"
$WorkspaceFile = Join-Path $JediPath "jedi-itagency.code-workspace"
$Repo = "ITAtech-Pro/itagency-workspace"

Write-Host "==> Checking gh..." -ForegroundColor Cyan
gh --version | Out-Null
gh auth status

Write-Host "==> Checking access to $Repo..." -ForegroundColor Cyan
try {
    gh repo view $Repo --json nameWithOwner,url | Out-Null
} catch {
    Write-Host ""
    Write-Host "No access to $Repo" -ForegroundColor Red
    Write-Host "Ask Anton Nesterenko to add you to the repository." -ForegroundColor Yellow
    exit 1
}

if (-not (Test-Path $WorkspacePath)) {
    Write-Host "==> Cloning to $WorkspacePath ..." -ForegroundColor Cyan
    New-Item -ItemType Directory -Force -Path (Split-Path $WorkspacePath) | Out-Null
    gh repo clone $Repo $WorkspacePath
} else {
    Write-Host "==> Folder exists: $WorkspacePath" -ForegroundColor Green
    Push-Location $WorkspacePath
    git pull
    Pop-Location
}

if (-not (Test-Path $WorkspaceFile)) {
    Write-Host "Workspace file not found: $WorkspaceFile" -ForegroundColor Red
    exit 1
}

Write-Host "==> Installing team skills..." -ForegroundColor Cyan
Push-Location $WorkspacePath
& ".\06 Toolkit\scripts\install-skills.ps1" -Targets cursor
Pop-Location

Write-Host ""
Write-Host "Done. Open in Cursor:" -ForegroundColor Green
Write-Host "cursor $WorkspaceFile"
