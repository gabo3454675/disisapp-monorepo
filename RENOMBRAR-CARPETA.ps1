# Ejecutar con Cursor cerrado (la carpeta no debe estar en uso).
$parent = Split-Path -Parent $PSScriptRoot
$old = Join-Path $parent "disisapp-monorepo"
$new = Join-Path $parent "MARFYL"
if (Test-Path $new) {
  Write-Error "Ya existe la carpeta MARFYL en $parent"
  exit 1
}
if (-not (Test-Path $old)) {
  Write-Error "No se encontró disisapp-monorepo en $parent"
  exit 1
}
Rename-Item -LiteralPath $old -NewName "MARFYL"
Write-Host "Listo: $new"
