# Levanta backend + frontend MARFYL (PowerShell)
$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
$dockerExe = 'C:\Program Files\Docker\Docker\resources\bin\docker.exe'

if (Test-Path $dockerExe) {
  Write-Host '>> Postgres Docker (5433)...' -ForegroundColor Cyan
  Set-Location $Root
  & $dockerExe compose -f docker-compose.marfyl.yml up -d
  Start-Sleep -Seconds 5
  Set-Location (Join-Path $Root 'backend')
  .\node_modules\.bin\prisma.cmd migrate deploy 2>$null
}

Write-Host '>> Backend :3001' -ForegroundColor Cyan
Start-Process powershell -ArgumentList @(
  '-NoExit', '-Command',
  "Set-Location '$Root\backend'; `$env:DEV_PREVIEW_AUTH='true'; npm run dev"
)

Start-Sleep -Seconds 3

Write-Host '>> Frontend :3003' -ForegroundColor Cyan
$port3003 = Get-NetTCPConnection -LocalPort 3003 -State Listen -ErrorAction SilentlyContinue
if ($port3003) {
  Write-Host '   Puerto 3003 ocupado — cierre el proceso anterior o use esa ventana.' -ForegroundColor Yellow
} else {
  Start-Process powershell -ArgumentList @(
    '-NoExit', '-Command',
    "Set-Location '$Root\frontend'; npx next dev -p 3003"
  )
}

Write-Host ''
Write-Host 'Abrir: http://localhost:3003' -ForegroundColor Green
Write-Host 'API:   http://localhost:3001/api' -ForegroundColor Green
