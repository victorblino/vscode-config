$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent

if (-not (Get-Command code -ErrorAction SilentlyContinue)) { throw "Comando 'code' nao encontrado. Instale o VS Code e reabra o terminal." }

$fonts = "$env:LOCALAPPDATA\Microsoft\Windows\Fonts"
if (-not (Test-Path "$fonts\FiraCode-Regular.ttf")) {
    Write-Host 'Instalando Fira Code...'
    $tmp = Join-Path $env:TEMP 'firacode-install'
    New-Item -ItemType Directory -Force $tmp, $fonts | Out-Null
    $rel = Invoke-RestMethod https://api.github.com/repos/tonsky/FiraCode/releases/latest
    $zip = ($rel.assets | Where-Object name -like 'Fira_Code_v*.zip' | Select-Object -First 1).browser_download_url
    Invoke-WebRequest $zip -OutFile "$tmp\fc.zip"
    Expand-Archive "$tmp\fc.zip" "$tmp\x" -Force
    $reg = 'HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts'
    Get-ChildItem "$tmp\x\ttf\*.ttf" | ForEach-Object {
        Copy-Item $_.FullName $fonts -Force
        New-ItemProperty -Path $reg -Name "$($_.BaseName) (TrueType)" -Value "$fonts\$($_.Name)" -PropertyType String -Force | Out-Null
    }
}

Write-Host 'Instalando extensoes...'
Get-Content "$root\extensions\extensions.txt" | Where-Object { $_.Trim() } | ForEach-Object { code --install-extension $_ --force }

$user = "$env:APPDATA\Code\User"
New-Item -ItemType Directory -Force $user | Out-Null
if (Test-Path "$user\settings.json") { Copy-Item "$user\settings.json" "$user\settings.json.bak" -Force }
Copy-Item "$root\settings\settings.json" "$user\settings.json" -Force

Write-Host 'Pronto. Reinicie o VS Code.'
