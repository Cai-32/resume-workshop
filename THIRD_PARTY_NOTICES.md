# Third-Party Notices

本项目的 MIT License 仅适用于本项目作者原创的代码与文档。下列第三方组件保留各自原有许可；随仓库或可执行文件分发时，请同时遵守对应许可。

## Bundled JavaScript libraries

| Component | Version | License | Copyright | Location |
|---|---|---|---|---|
| [html2canvas](https://github.com/niklasvh/html2canvas) | 1.4.1 | MIT | Copyright (c) 2022 Niklas von Hertzen | `web/libs/html2canvas.min.js` |
| [jsPDF](https://github.com/parallax/jsPDF) | 2.5.1 | MIT | Copyright (c) 2010-2021 James Hall and contributors | `web/libs/jspdf.umd.min.js` |

这两个文件的原始许可声明保留在压缩文件头部。它们的 MIT 许可摘要如下：

> Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:
>
> The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.
>
> THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

## Runtime / build dependencies

以下组件不在源码仓库中再分发，但运行源码或构建桌面版时可能使用：

- [pywebview](https://github.com/r0x0r/pywebview) — BSD 3-Clause
- [pythonnet](https://github.com/pythonnet/pythonnet) — MIT
- [PyInstaller](https://github.com/pyinstaller/pyinstaller) — GPL-2.0-or-later with a special exception for bundling executables
- [Microsoft Edge WebView2](https://developer.microsoft.com/microsoft-edge/webview2/) — 随 Windows 或由 Microsoft 分发，适用其自身许可

## Fonts and external resources

- 单文件 `简历工坊.html` 可选择从 CDN 加载 **Noto Sans SC** 字体；该字体由 Google / Adobe 以 SIL Open Font License 1.1 发布，本项目不再分发字体文件。
- 桌面版优先使用操作系统自带的 Microsoft YaHei 等字体，不随项目分发字体文件。

具体许可文本以各上游项目发布页及随附文件为准。
