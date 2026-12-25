@echo off
chcp 936 >nul 2>nul
cd /d "%~dp0"
title 简历工坊 - 环境诊断

echo ===== 简历工坊 环境诊断 =====
echo 当前目录：%cd%
echo.

set "PY="
python -c "import sys" >nul 2>nul
if not errorlevel 1 set "PY=python"
if not defined PY (
  py -3 -c "import sys" >nul 2>nul
  if not errorlevel 1 set "PY=py -3"
)
if not defined PY goto END

echo [解释器]
%PY% -c "import sys;print(sys.executable);print(sys.version)"
echo.
echo [关键包版本]
%PY% -c "import importlib.metadata as m;print('pywebview',m.version('pywebview'))" 2>nul || echo   pywebview 未安装
%PY% -c "import importlib.metadata as m;print('pythonnet',m.version('pythonnet'))" 2>nul || echo   pythonnet 未安装/不适用
%PY% -c "import importlib.metadata as m;print('pyinstaller',m.version('pyinstaller'))" 2>nul || echo   pyinstaller 未安装
%PY% -c "import importlib.metadata as m;print('setuptools',m.version('setuptools'))" 2>nul || echo   setuptools 版本元数据缺失（会触发 hook-setuptools 报错）
echo.
echo [界面文件]
if exist "web\index.html" (echo   web\index.html OK) else (echo   web\index.html 缺失)
if exist "hooks\hook-setuptools.py" (echo   hooks 覆盖文件 OK) else (echo   hooks 覆盖文件 缺失)
echo.
echo [WebView2 运行时]
reg query "HKLM\SOFTWARE\WOW6432Node\Microsoft\EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}" >nul 2>nul && echo   已安装 || echo   未检测到（Win10 需装官方运行时）
echo.
echo 诊断结束，把本窗口截图发我。

:END
pause
