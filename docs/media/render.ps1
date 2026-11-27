# Renders the README images in docs/ from docs/media/render.html with headless Microsoft Edge.
#   powershell -ExecutionPolicy Bypass -File docs\media\render.ps1
$ErrorActionPreference = 'Stop'
$edge = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
$page = (Resolve-Path "$PSScriptRoot\render.html").Path -replace '\\', '/'
$docs = (Resolve-Path "$PSScriptRoot\..").Path

$views = @{ cover = 560; styles = 520; colors = 340; themes = 460 }
foreach ($v in $views.Keys) {
    $out = Join-Path $docs "$v.png"
    & $edge --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=2 `
        --default-background-color=00000000 --virtual-time-budget=3000 `
        --window-size="1280,$($views[$v])" --screenshot="$out" "file:///$page`?v=$v" | Out-Null
    Write-Host "wrote $out"
}
