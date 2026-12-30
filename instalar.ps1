# Copia las skills a tu carpeta de usuario. Sobrescribe las que tengan el mismo nombre.
$ErrorActionPreference = 'Stop'
foreach ($n in 'agents', 'codex', 'claude') {
    $destino = Join-Path $HOME ".$n\skills"
    New-Item -ItemType Directory -Force $destino | Out-Null
    Copy-Item (Join-Path $PSScriptRoot "$n\*") $destino -Recurse -Force
}
Write-Host 'Skills instaladas. Reinicia Claude Code / Codex / T3 Code.'
