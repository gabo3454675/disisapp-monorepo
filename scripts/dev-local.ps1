# MARFYL — entorno local sin login (UI + API preview) + opcional Gemini
$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

Write-Host '>> Docker Postgres (5433)...' -ForegroundColor Cyan
$docker = Get-Command docker -ErrorAction SilentlyContinue
if ($docker) {
  docker compose -f docker-compose.marfyl.yml up -d
  Start-Sleep -Seconds 4
} else {
  Write-Host '[WARN] Docker no en PATH — omitiendo BD' -ForegroundColor Yellow
}

$env:DATABASE_URL = 'postgresql://marfyl:marfyl_dev@localhost:5433/marfyl_db'
$env:DEV_PREVIEW_AUTH = 'true'
$env:DEV_PREVIEW_ORG_ID = '1'

Set-Location (Join-Path $Root 'backend')
if (-not (Test-Path '.env')) {
  Copy-Item '.env.example' '.env'
  (Get-Content '.env') -replace 'DATABASE_URL=.*', 'DATABASE_URL="postgresql://marfyl:marfyl_dev@localhost:5433/marfyl_db?schema=public"' | Set-Content '.env'
}
if (-not (Select-String -Path '.env' -Pattern 'DEV_PREVIEW_AUTH' -Quiet)) {
  @"

DEV_PREVIEW_AUTH=true
DEV_PREVIEW_ORG_ID=1
# GEMINI_API_KEY=tu_clave_aqui
GEMINI_MODEL=gemini-2.0-flash
"@ | Add-Content '.env'
}

Write-Host '>> Migraciones...' -ForegroundColor Cyan
.\node_modules\.bin\prisma.cmd generate 2>$null
.\node_modules\.bin\prisma.cmd migrate deploy 2>$null

Set-Location (Join-Path $Root 'frontend')
if (-not (Test-Path '.env.local')) {
  @"
NEXT_PUBLIC_API_URL=http://localhost:3001/api
NEXT_PUBLIC_FISCAL_PREVIEW=true
"@ | Set-Content '.env.local'
}

Write-Host ''
Write-Host 'Listo. En dos terminales:' -ForegroundColor Green
Write-Host '  1) backend:  cd backend; npm run dev'
Write-Host '  2) frontend: cd frontend; npx next dev -p 3003'
Write-Host ''
Write-Host 'Abrir: http://localhost:3003  (sin login)' -ForegroundColor Green
Write-Host 'API:    http://localhost:3001/api' -ForegroundColor Green
