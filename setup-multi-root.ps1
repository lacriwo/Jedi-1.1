# Локальная настройка multi-root: jedi-1.1 + itagency-workspace
# Запуск: PowerShell в папке Jedi-1.1 → .\setup-multi-root.ps1

$ErrorActionPreference = "Stop"

$JediPath = "C:\Users\lacri\Documents\Jedi-1.1"
$WorkspacePath = "D:\Work\05 Work"
$WorkspaceFile = Join-Path $JediPath "jedi-itagency.code-workspace"
$Repo = "ITAtech-Pro/itagency-workspace"

Write-Host "==> Проверка gh..." -ForegroundColor Cyan
gh --version | Out-Null
gh auth status

Write-Host "==> Проверка доступа к $Repo..." -ForegroundColor Cyan
try {
    gh repo view $Repo --json nameWithOwner,url | Out-Null
} catch {
    Write-Host ""
    Write-Host "Нет доступа к $Repo." -ForegroundColor Red
    Write-Host "Попросите Антона Нестеренко добавить вас в репозиторий, затем повторите." -ForegroundColor Yellow
    exit 1
}

if (-not (Test-Path $WorkspacePath)) {
    Write-Host "==> Клонирование в $WorkspacePath ..." -ForegroundColor Cyan
    New-Item -ItemType Directory -Force -Path (Split-Path $WorkspacePath) | Out-Null
    gh repo clone $Repo $WorkspacePath
} else {
    Write-Host "==> Папка уже есть: $WorkspacePath" -ForegroundColor Green
    Push-Location $WorkspacePath
    git pull
    Pop-Location
}

if (-not (Test-Path $WorkspaceFile)) {
    Write-Host "Файл workspace не найден: $WorkspaceFile" -ForegroundColor Red
    Write-Host "Убедитесь, что jedi-itagency.code-workspace лежит в $JediPath"
    exit 1
}

Write-Host "==> Установка командных скиллов..." -ForegroundColor Cyan
Push-Location $WorkspacePath
& ".\06 Toolkit\scripts\install-skills.ps1" -Targets cursor
Pop-Location

Write-Host ""
Write-Host "Готово. Откройте workspace в Cursor:" -ForegroundColor Green
Write-Host ('  cursor "' + $WorkspaceFile + '"')
Write-Host ""
Write-Host 'Или в меню Cursor: File - Open Workspace from File - jedi-itagency.code-workspace'
