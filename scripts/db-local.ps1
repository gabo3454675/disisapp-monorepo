# MARFYL — Postgres local + migraciones Prisma
# Requiere Docker Desktop en PATH o reiniciar terminal tras instalarlo.

$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

$docker = Get-Command docker -ErrorAction SilentlyContinue
if (-not $docker) {
  $candidates = @(
    "${env:ProgramFiles}\Docker\Docker\resources\bin\docker.exe",
    "${env:LocalAppData}\Docker\wsl\docker.exe"
  )
  foreach ($c in $candidates) {
    if (Test-Path $c) { $docker = @{ Source = $c }; break }
  }
}
if (-not $docker) {
  Write-Host '[ERROR] Docker no encontrado. Instale Docker Desktop y vuelva a ejecutar.' -ForegroundColor Red
  exit 1
}

$dockerExe = if ($docker.Source) { $docker.Source } else { 'docker' }
Write-Host '>> Levantando Postgres (puerto 5433)...' -ForegroundColor Cyan
& $dockerExe compose -f docker-compose.marfyl.yml up -d

Write-Host '>> Esperando healthcheck...' -ForegroundColor Cyan
$ready = $false
for ($i = 0; $i -lt 30; $i++) {
  $status = & $dockerExe inspect -f '{{.State.Health.Status}}' marfyl-postgres 2>$null
  if ($status -eq 'healthy') { $ready = $true; break }
  Start-Sleep -Seconds 2
}
if (-not $ready) {
  Write-Host '[WARN] Healthcheck no confirmado; intentando migración igualmente...' -ForegroundColor Yellow
}

$env:DATABASE_URL = 'postgresql://marfyl:marfyl_dev@localhost:5433/marfyl_db'
Set-Location (Join-Path $Root 'backend')
Write-Host '>> prisma generate + migrate deploy...' -ForegroundColor Cyan
.\node_modules\.bin\prisma.cmd generate
.\node_modules\.bin\prisma.cmd migrate deploy
Write-Host '[OK] Base de datos lista.' -ForegroundColor Green
