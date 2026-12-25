@echo off
chcp 936 >nul 2>nul
cd /d "%~dp0"
title 简历工坊 - 启动

if not exist "app.py" goto NOFILES

set "PY="
python -c "import sys" >nul 2>nul
if not errorlevel 1 set "PY=python"
if not defined PY (
  py -3 -c "import sys" >nul 2>nul
  if not errorlevel 1 set "PY=py -3"
)
if not defined PY goto NOPY

%PY% -c "import webview" >nul 2>nul
if errorlevel 1 (
  echo 首次运行，正在安装依赖，请稍候 ...
  %PY% -m pip install -r requirements.txt
  if errorlevel 1 goto PIPFAIL
)

echo 正在启动简历工坊 ...
where pythonw >nul 2>nul
if not errorlevel 1 (
  start "" pythonw app.py
  exit /b 0
)
where pyw >nul 2>nul
if not errorlevel 1 (
  start "" pyw -3 app.py
  exit /b 0
)
start "" %PY% app.py
exit /b 0

:NOPY
echo [X] 没有找到可用的 Python，请先安装 Python 3.9+ 并勾选 Add Python to PATH。
pause
exit /b 1

:PIPFAIL
echo [X] 依赖安装失败，请检查网络后重试。
pause
exit /b 1

:NOFILES
echo [X] 缺少 app.py，请先完整解压压缩包。
pause
exit /b 1
