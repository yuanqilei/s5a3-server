# S5A3 服务端管理工具

Windows 桌面运维工具，用于管理单台 S5A3 服务器，包含服务端部署与更新、数据库备份/恢复、登录器服务端发布和 GM 状态维护。

## 使用

1. 解压分享包到可写目录，运行 `S5A3服务端管理.exe`。
2. 首次使用时填写自己的服务器连接信息，并选择源码仓库或本机源码包。
3. 保存的个人配置位于工具目录；密码通过当前 Windows 用户的 DPAPI 保护。不要把运行后的 `s5a3_config.json` 发给他人。

分享包不含服务器地址、密码、令牌、日志、数据库备份或玩家数据。服务器源码仓库需由使用者自行填写；PurpleMagic 默认来源为原作者公开仓库。

## 作者与使用范围

作者：仙人（QQ：439385591）。感谢袜子不干大佬开源分享。

本工具仅供单机部署使用；商业行为与作者无关。

## 从源码构建

需要 Python 3.12、Pillow、paramiko 和 PyInstaller：

```powershell
py -3.12 -m pip install Pillow paramiko PyInstaller
pwsh -File .\build.ps1
```

产物位于 `dist\S5A3服务端管理.exe`。构建输出和个人配置不提交到源码仓库。
