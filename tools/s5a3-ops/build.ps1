# 构建 S5A3 服务端管理工具（Windows）
# 需要：Python 3.12、Pillow、paramiko、PyInstaller
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$PyLauncher = Get-Command py -ErrorAction SilentlyContinue
if (-not $PyLauncher) {
    throw "未找到 Python 启动器 py；请安装 Python 3.12 并启用 Python Launcher。"
}

& $PyLauncher.Source -3.12 -m PyInstaller --noconfirm --clean --onefile --windowed `
  --name "S5A3服务端管理" `
  --icon "S5A3工具图标.ico" `
  --version-file "version_info.txt" `
  --add-data "S5A3BG.jpg;." `
  s5a3_deploy_tool.py
if ($LASTEXITCODE -ne 0) { throw "PyInstaller 构建失败，退出码：$LASTEXITCODE" }

Write-Host ""
Write-Host "产物: dist\S5A3服务端管理.exe"
Get-ChildItem dist\*.exe | Select-Object Name, Length
Write-Host "自检: .\dist\S5A3服务端管理.exe --selftest"
