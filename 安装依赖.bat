@echo off
chcp 936 >nul 2>nul
cd /d "%~dp0"
title 简历工坊 - 安装依赖

echo ===== 安装依赖（会把完整过程打印出来）=====
echo.

set "PY="
python -c "import sys" >nul 2>nul
if not errorlevel 1 set "PY=python"
if not defined PY (
  py -3 -c "import sys" >nul 2>nul
  if not errorlevel 1 set "PY=py -3"
)
if not defined PY (
  echo [X] 没找到 Python，请先安装 https://www.python.org/downloads/
  pause
  exit /b 1
)

echo 解释器：%PY%
%PY% -c "import sys;print(sys.executable,sys.version)"
echo.
echo 升级 pip ...
%PY% -m pip install --upgrade pip
echo.
echo 安装 pywebview / pythonnet / pyinstaller ...
%PY% -m pip install -r requirements.txt --no-cache-dir
echo.
echo 验证 ...
%PY% -c "import webview, PyInstaller; print('依赖 OK')"
if errorlevel 1 (
  echo.
  echo 默认源失败，尝试清华镜像 ...
  %PY% -m pip install pywebview pyinstaller -i https://pypi.tuna.tsinghua.edu.cn/simple
  %PY% -c "import webview, PyInstaller; print('依赖 OK')"
)
echo.
echo ===== 结束，把上面的报错（如果有）发我 =====
pause
