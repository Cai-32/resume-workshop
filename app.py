#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
简历工坊 · 桌面版
------------------------------------------------
把单文件 HTML 简历制作器包成独立桌面程序：
- 独立窗口运行，不打开浏览器、不依赖网络
- 导出 PDF / 导出数据 / 导入数据 走系统原生文件对话框
- Windows 使用 Edge WebView2（Win10 需装运行时，Win11 自带）

开发运行：  python app.py
打包 exe：  双击「打包.bat」（生成 dist/简历工坊.exe）
"""

import base64
import os
import pathlib
import sys

APP_NAME = "简历工坊"
APP_TITLE = "简历工坊 · 简历制作器"
VERSION = "1.1.3"

# ---------------------------------------------------------------- 路径处理
def resource_root() -> pathlib.Path:
    """PyInstaller 打包后资源在 _MEIPASS，开发时在脚本同级目录。"""
    if getattr(sys, "frozen", False):
        return pathlib.Path(getattr(sys, "_MEIPASS", pathlib.Path(sys.executable).parent))
    return pathlib.Path(__file__).resolve().parent


def user_data_dir() -> pathlib.Path:
    """状态（localStorage）与配置的落地目录。"""
    if os.name == "nt":
        base = pathlib.Path(os.environ.get("LOCALAPPDATA", pathlib.Path.home())) / APP_NAME
    elif sys.platform == "darwin":
        base = pathlib.Path.home() / "Library" / "Application Support" / APP_NAME
    else:
        base = pathlib.Path.home() / ".local" / "share" / APP_NAME
    base.mkdir(parents=True, exist_ok=True)
    return base


def default_dir() -> str:
    """另存为对话框的默认目录：优先桌面，其次文档。"""
    home = pathlib.Path.home()
    for name in ("Desktop", "OneDrive/Desktop", "Documents"):
        p = home / name
        if p.is_dir():
            return str(p)
    return str(home)


# ---------------------------------------------------------------- 原生桥
class Api:
    """暴露给 JS 的接口：window.pywebview.api.xxx()"""

    def __init__(self):
        self.window = None

    # ---- 工具 ----
    def _save_dialog(self, filename: str, file_types: tuple):
        fmt = "、".join(t.split("(*")[0].strip() for t in file_types)
        try:
            return self.window.create_file_dialog(
                _dlg_save(),
                directory=default_dir(),
                save_filename=filename,
                file_types=file_types,
            )
        except Exception:
            return None

    def _open_dialog(self, file_types: tuple):
        try:
            return self.window.create_file_dialog(_dlg_open(), directory=default_dir(), file_types=file_types)
        except Exception:
            return None

    # ---- PDF ----
    def save_pdf(self, b64: str, filename: str):
        """接收前端生成的 PDF（base64），弹原生另存为并落盘。"""
        try:
            data = b64.split(",")[-1] if "," in b64[:64] else b64
            raw = base64.b64decode(data)
        except Exception as e:
            return "ERR:数据解码失败 %s" % e

        path = self._save_dialog(filename or "简历.pdf", ("PDF 文件 (*.pdf)",))
        if not path:
            return "CANCELLED"
        path = path[0] if isinstance(path, (list, tuple)) else path
        if not str(path).lower().endswith(".pdf"):
            path = str(path) + ".pdf"
        try:
            with open(path, "wb") as f:
                f.write(raw)
            return "OK:" + str(path)
        except Exception as e:
            return "ERR:写入失败 %s" % e

    # ---- JSON ----
    def save_json(self, text: str, filename: str):
        path = self._save_dialog(filename or "简历数据.json", ("JSON 文件 (*.json)",))
        if not path:
            return "CANCELLED"
        path = path[0] if isinstance(path, (list, tuple)) else path
        if not str(path).lower().endswith(".json"):
            path = str(path) + ".json"
        try:
            with open(path, "w", encoding="utf-8") as f:
                f.write(text)
            return "OK:" + str(path)
        except Exception as e:
            return "ERR:写入失败 %s" % e

    def load_json(self):
        path = self._open_dialog(("JSON 文件 (*.json)",))
        if not path:
            return None
        path = path[0] if isinstance(path, (list, tuple)) else path
        try:
            with open(path, "r", encoding="utf-8") as f:
                return f.read()
        except Exception:
            return None

    # ---- 信息 ----
    def info(self):
        return {"name": APP_NAME, "version": VERSION, "platform": sys.platform}


def _dlg_save():
    """兼容 pywebview 5 / 6（FileDialog 枚举 vs 旧常量）。"""
    import webview
    fd = getattr(webview, "FileDialog", None)
    return fd.SAVE if fd else webview.SAVE_DIALOG


def _dlg_open():
    import webview
    fd = getattr(webview, "FileDialog", None)
    return fd.OPEN if fd else webview.OPEN_DIALOG


# ---------------------------------------------------------------- 启动
def main():
    import webview

    index = resource_root() / "web" / "index.html"
    if not index.is_file():
        raise SystemExit("缺少界面文件：%s" % index)

    api = Api()
    data_dir = user_data_dir()

    window = webview.create_window(
        APP_TITLE,
        url=index.as_uri(),
        js_api=api,
        width=1440,
        height=920,
        min_size=(1080, 680),
        background_color="#eef1f5",
        text_select=True,
    )
    api.window = window

    kwargs = dict(
        http_server=False,          # 本地文件，无需起服务
        private_mode=False,         # 保留 localStorage，下次打开还在
        storage_path=str(data_dir), # 状态存到这个目录
        debug=bool(os.environ.get("RESUME_DEBUG")),
    )

    # Windows 优先 Edge WebView2（Chromium 内核，与浏览器渲染一致）
    if os.name == "nt":
        try:
            webview.start(gui="edgechromium", **kwargs)
            return
        except Exception:
            pass  # WebView2 缺失时退回默认后端
    webview.start(**kwargs)


if __name__ == "__main__":
    try:
        main()
    except Exception:
        import traceback
        traceback.print_exc()
        if os.name == "nt":
            try:
                import ctypes
                ctypes.windll.user32.MessageBoxW(
                    0,
                    "启动失败，常见原因是缺少 Edge WebView2 运行时。\n"
                    "请安装后在 https://developer.microsoft.com/microsoft-edge/webview2/ 重试。\n\n"
                    + traceback.format_exc(limit=2),
                    "简历工坊",
                    0x10,
                )
            except Exception:
                pass
        raise
