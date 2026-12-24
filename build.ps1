param(
    [switch]$Clean
)

$ErrorActionPreference = "Stop"

# プロジェクトルートに移動
Set-Location $PSScriptRoot

# VS 開発環境をロード（公式 DLL モジュール方式、Build Tools 対応）
$vswhere = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe"
$vsPath = & $vswhere -products '*' -latest -property installationPath  # Build Tools 単体環境にも対応
if (-not $vsPath) { Write-Error "Visual Studio / Build Tools が見つからない"; exit 1 }

$devShellDll = Join-Path $vsPath "Common7\Tools\Microsoft.VisualStudio.DevShell.dll"
if (-not (Test-Path $devShellDll)) { Write-Error "DevShell.dll が見つからない: $devShellDll"; exit 1 }
Import-Module $devShellDll
Enter-VsDevShell -VsInstallPath $vsPath -SkipAutomaticLocation -DevCmdArguments "-arch=x64"

if ($Clean) {
    Write-Host "クリーンビルドを実行します..." -ForegroundColor Cyan
    if (Test-Path "build") {
        Remove-Item -Recurse -Force "build"
    }
    cmake -B build -G "Visual Studio 18 2026"
}

# ビルド実行
Write-Host "ビルド中..." -ForegroundColor Cyan
cmake --build build --config Release

if ($LASTEXITCODE -eq 0) {
    Write-Host "`nビルド成功" -ForegroundColor Green
    Write-Host "実行ファイル: $PSScriptRoot\build\Release\monitor-off.exe" -ForegroundColor Green

    # zip 化
    $zipPath = "$PSScriptRoot\build\monitor-off-windows-x86_64.zip"
    if (Test-Path $zipPath) {
        Remove-Item $zipPath -Force
    }
    Write-Host "`nzip 作成中..." -ForegroundColor Cyan
    Compress-Archive -Path "$PSScriptRoot\build\Release\monitor-off.exe" -DestinationPath $zipPath
    Write-Host "zip ファイル: $zipPath" -ForegroundColor Green
} else {
    Write-Host "`nビルド失敗" -ForegroundColor Red
    exit 1
}
