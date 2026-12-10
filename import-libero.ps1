param([string]$Source = 'C:\Users\ibrahimovic\Desktop\Projects\reachy_pollen\qwen3vl\reachy_smodp\portfolio\libero90')
$ErrorActionPreference = 'Stop'
$files = @(Get-ChildItem -LiteralPath $Source -File -Filter '*.mp4' | Sort-Object Name)
if ($files.Count -ne 5) { throw "Expected exactly 5 MP4 files in $Source, found $($files.Count). No files copied." }
$dest = Join-Path $PSScriptRoot 'assets\videos'
New-Item -ItemType Directory -Path $dest -Force | Out-Null
for ($i=0; $i -lt 5; $i++) {
    $name = 'libero_task_{0:00}.mp4' -f ($i+1)
    $out = Join-Path $dest $name
    Copy-Item -LiteralPath $files[$i].FullName -Destination $out -Force
    Write-Host "$($files[$i].Name) -> $name"
    if ($files[$i].Length -ge 100MB) { Write-Warning "$name is at least 100 MiB; compress before uploading to GitHub." }
}
Write-Host 'Done. Open index.html to preview. Verify task order and update task names in index.html.'
