@echo off
chcp 65001 >nul
cd /d "%~dp0"

where node >nul 2>nul
if %errorlevel%==0 (
  echo 正在用 Node 启动本地服务：http://127.0.0.1:8080/index.html
  start "" "http://127.0.0.1:8080/index.html"
  node server.js
  goto :eof
)

where python >nul 2>nul
if %errorlevel%==0 (
  echo 正在用 Python 启动本地服务：http://127.0.0.1:8000/index.html
  start "" "http://127.0.0.1:8000/index.html"
  python -m http.server 8000
  goto :eof
)

echo.
echo 没有找到 Node.js 或 Python，无法启动本地服务。
echo 安装任一个后重新双击本文件即可。
echo.
pause
