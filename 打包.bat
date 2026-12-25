@echo off
chcp 936 >nul 2>nul
setlocal
cd /d "%~dp0"
title 简历工坊 - 打包
set "LOG=%TEMP%\简历工坊_build_log.txt"
set "MIRROR=https://pypi.tuna.tsinghua.edu.cn/simple"

echo ==========================================
echo    简历工坊 - 打包为单文件 exe
echo ==========================================
echo.

if not exist "app.py" goto NOFILES
if not exist "web\index.html" goto NOFILES

set "PY="
python -c "import sys" >nul 2>nul
if not errorlevel 1 set "PY=python"
if not defined PY (
  py -3 -c "import sys" >nul 2>nul
  if not errorlevel 1 set "PY=py -3"
)
if not defined PY goto NOPY

echo 使用的解释器：
%PY% -c "import sys;print('   ',sys.executable,'Python',sys.version.split()[0])"
echo.

echo [1/4] 升级 pip / setuptools / wheel ...
%PY% -m pip install -U pip setuptools wheel -i %MIRROR%
echo.

echo [2/4] 检查依赖 ...
%PY% -c "import webview, PyInstaller" >nul 2>nul
if not errorlevel 1 goto DEPS_OK
echo     缺少依赖，开始安装 ...
%PY% -m pip install -r requirements.txt --no-cache-dir -i %MIRROR%
if errorlevel 1 (
  %PY% -m pip install -r requirements.txt --no-cache-dir
)
%PY% -c "import webview, PyInstaller" >nul 2>nul
if errorlevel 1 goto PIPFAIL

:DEPS_OK
%PY% -c "import PyInstaller,importlib.metadata as m;print('    PyInstaller',PyInstaller.__version__,'| setuptools',m.version('setuptools'))"
echo.

echo [3/4] 同步界面文件 ...
if exist "..\简历制作器.html" copy /Y "..\简历制作器.html" "web\index.html" >nul
echo     OK
echo.

echo [4/4] 打包中，约 1-3 分钟，请勿关闭窗口 ...
echo --------------------------------------------------
%PY% -m PyInstaller --noconfirm --clean --onefile --windowed --name "简历工坊" --add-data "web;web" --additional-hooks-dir hooks --exclude-module setuptools --exclude-module pkg_resources --collect-all webview --collect-all clr_loader --hidden-import clr --hidden-import webview.platforms.edgechromium --hidden-import webview.platforms.winforms app.py > "%LOG%" 2>&1
echo --------------------------------------------------

if exist "dist\简历工坊.exe" goto OK
if not errorlevel 1 goto BUILDERR
goto BUILDERR

:OK
echo.
echo [OK] 打包完成：%cd%\dist\简历工坊.exe
echo      这个 exe 可单独复制到任何 Win10/Win11 电脑双击运行。
echo      完整日志：%LOG%
start "" explorer "dist"
echo.
pause
exit /b 0

:NOPY
echo [X] 没有找到可用的 Python。
echo     请到 https://www.python.org/downloads/ 安装 3.9 以上版本，
echo     安装第一屏勾选 "Add Python to PATH"，装完重启电脑再试。
echo.
pause
exit /b 1

:PIPFAIL
echo [X] 依赖安装失败。请在能装包的终端里执行：
echo         %PY% -m pip install pywebview pyinstaller -i %MIRROR%
echo     成功后再双击本文件（已装好会跳过安装）。
echo.
pause
exit /b 1

:BUILDERR
echo [X] 打包失败，日志：%LOG%
echo.
echo     如果日志里出现 hook-setuptools.py 和 TypeError，说明是商店版 Python
echo     的 setuptools 元数据问题。本版已用 hooks 目录覆盖该 hook 规避；
echo     若仍失败，建议改装官网版 Python（python.org）后重试，它更稳定。
echo.
notepad "%LOG%"
pause
exit /b 1

:NOFILES
echo [X] 当前目录缺少 app.py 或 web\index.html。
echo     请先完整解压，再双击解压目录里的「打包.bat」。
echo.
pause
exit /b 1
