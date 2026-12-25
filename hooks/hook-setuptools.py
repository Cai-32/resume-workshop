# -*- coding: utf-8 -*-
"""
覆盖 PyInstaller 自带的 hook-setuptools.py。

原因：官方 hook 里有 `if setuptools_info.version < (71, 0):`，
当 setuptools 的元数据缺失版本号（微软商店版 Python 常见）时，
version 为 None，直接 TypeError 让整个打包中断。

本程序运行时用不到 setuptools，因此这里不收集任何额外内容。
"""
hiddenimports = []
excludedimports = ["pkg_resources", "setuptools._distutils", "_distutils_hack"]
datas = []
