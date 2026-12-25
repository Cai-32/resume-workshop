# 简历工坊 · Resume Workshop

> 一个真正重排版、而不是只换颜色的本地简历制作器。

[![Version](https://img.shields.io/badge/version-1.1.2-4c6f9c)](CHANGELOG.md)
[![License](https://img.shields.io/badge/license-MIT-2ea44f)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows%2010%20%7C%2011-0078d4)](https://github.com/Cai-32/resume-workshop/releases/latest)
[![Python](https://img.shields.io/badge/Python-3.9%2B-3776ab)](requirements.txt)

「简历工坊」是一个注重**信息结构与版式**的简历制作器：五套结构完全不同的模板，六套可独立切换的主题色系，支持 A4 实时分页、照片、拖拽排序、数据导入导出，以及图片型和矢量文字型两种 PDF 导出方式。

项目同时提供**单文件 HTML 版**和 **Python 桌面版**，所有编辑和导出都在本机完成，不需要注册账号，也不会上传简历内容。

![五套版式模板预览](模板预览.png)

## 功能特色

- **五套真正的版式模板**：色块经典、侧栏档案、成长时间轴、名片横幅、编辑留白。改变的是姓名牌、信息层级、日期轨道、分栏结构和卡片组织方式，而非简单换色。
- **独立主题色系**：保留蓝灰经典、深墨商务、墨绿清简、天蓝轻盈、砖红沉稳、黑白极简六套配色，也可以自定义主色与标题色。切换模板不会改动色系，切换色系不会改动结构。
- **实时 A4 预览与自动分页**：所见即所得，长内容会自动分页；侧栏续页、时间轴节点与章节编号都会随分页延续。
- **完整的内容编辑**：基本信息、栏目标题、条目、正文、照片都可编辑，可增删栏目与条目，并支持拖拽排序。
- **两种 PDF 输出**：内置「导出 PDF」生成高分辨率图片型 PDF；「打印」走系统打印，可输出文字可复制、可检索的矢量 PDF。
- **本地数据与迁移**：编辑内容自动保存在本机；支持 JSON 导入导出，换电脑或清浏览器前可以手动备份。
- **离线桌面版**：Python + PyWebView（Edge WebView2），导出库已内置，PDF 与 JSON 走系统原生另存为对话框。

## 版式模板

| 模板 | 结构特点 |
|---|---|
| **色块经典** | 渐变姓名牌自动读取「姓名」和「求职意向」；柔和浅色信息卡；胶囊栏目标题；每条经历前用圆角渐变小标记引导视线，不再使用贯穿整页的长竖线 |
| **侧栏档案** | 左侧整栏深色个人档案（照片、姓名、联系方式等），右侧为编号经历模块；续页保留精简侧栏 |
| **成长时间轴** | 姓名居中，基本信息为三列卡片，日期列对齐在时间轴左侧，栏目编号与经历节点沿竖线展开 |
| **名片横幅** | 通栏渐变名片页眉集中展示姓名、求职意向和联系方式，下方经历为带强调边的模块卡片 |
| **编辑留白** | 衬线大标题、书刊式章节编号、细线分隔和破折号项目符号，减少色块，用字号与留白建立层级 |

> 预览图中的「林嘉行」及联系方式均为虚构演示数据。

## 快速开始

### 方式一：直接运行桌面版（推荐）

前往 [Releases](https://github.com/Cai-32/resume-workshop/releases/latest) 下载 Windows 版 `ResumeWorkshop-v1.1.2-win-x64.exe`，双击即可使用。

系统要求：Windows 10（1903+）/ Windows 11，64 位；Windows 11 已自带 Edge WebView2 运行时。

### 方式二：打开单文件 HTML 版

直接双击 [`简历工坊.html`](简历工坊.html) 即可在浏览器中使用。

> HTML 版通过 CDN 加载字体和导出所需的 html2canvas / jsPDF，首次打开和导出时需要联网。需要完全离线请使用桌面版。

### 方式三：从源码运行 Python 桌面版

需要 Python 3.9+ 与 Edge WebView2 运行时。

```powershell
git clone https://github.com/Cai-32/resume-workshop.git
cd resume-workshop
python -m pip install -r requirements.txt
python app.py
```

也可以直接双击 [`启动.bat`](启动.bat)，Windows 下会调用本机 Python 启动窗口版。

## 使用方法

1. 在左侧 **填写信息** 中编辑基本信息、栏目和条目；拖拽标题前的点阵手柄可以调整栏目或条目的顺序。
2. 打开 **设置 → 版式模板**，选择五套结构之一。切换模板只会重新排版，不会改动文字、照片、颜色或字号。
3. 在 **设置 → 主题色系** 选择六套配色之一，或使用「自定义颜色」修改主色与标题色。
4. 可在「线条与形状」「字号与行距」「页眉」「内容选项」中继续微调。圆角与矩形宽只对「色块经典」生效，其余模板使用各自固定的结构线型。
5. 点击底部 **导出 PDF** 生成图片型 PDF；需要文字可复制的版本时点击 **打印**，选择「Microsoft Print to PDF」或其他 PDF 打印机。
6. 换电脑前可点击 **导出数据** 保存 JSON；在新设备点击 **导入数据** 即可恢复，模板、色系、照片和文字都会随数据一起迁移。

详细说明和常见问题见 [`使用说明.md`](使用说明.md)。

## 项目结构

```text
.
├─ 简历工坊.html          单文件 HTML 版（可直接在浏览器打开）
├─ web/
│  ├─ index.html          Python 桌面版界面（含离线库加载与原生桥接）
│  └─ libs/               html2canvas、jsPDF（离线导出）
├─ app.py                 Python 桌面窗口与原生文件对话框桥
├─ requirements.txt       Python 依赖
├─ hooks/                 PyInstaller 自定义 hook
├─ 启动.bat / 安装依赖.bat / 打包.bat / 诊断.bat
├─ 模板预览.png           五套模板预览图
├─ 使用说明.md            详细使用手册
├─ CHANGELOG.md           版本记录
├─ THIRD_PARTY_NOTICES.md 第三方组件许可说明
├─ LICENSE                MIT License
└─ README.md
```

## 构建 Windows 可执行文件

在 Windows 上双击 [`打包.bat`](打包.bat)，脚本会调用 PyInstaller，把 `web/` 和 `app.py` 打成单个 `dist\简历工坊.exe`。打包中间文件与可执行文件已在 `.gitignore` 中忽略，源码仓库不提交编译产物。

命令行等价思路：

```powershell
python -m pip install -r requirements.txt
pyinstaller --noconfirm --clean --onefile --windowed --name "简历工坊" `
  --add-data "web;web" --additional-hooks-dir hooks `
  --exclude-module setuptools --exclude-module pkg_resources `
  --collect-all webview --collect-all clr_loader `
  --hidden-import clr --hidden-import webview.platforms.edgechromium `
  --hidden-import webview.platforms.winforms app.py
```

## 技术栈

- **界面**：原生 HTML / CSS / JavaScript，A4 毫米级排版与分页
- **导出**：html2canvas 1.4.1 + jsPDF 2.5.1
- **桌面壳**：Python 3、pywebview、Edge WebView2
- **打包**：PyInstaller（one-file）

## 数据与隐私

简历内容、设置与照片只保存在当前浏览器 / 桌面窗口的本地存储中，桌面版的数据目录为 `%LOCALAPPDATA%\简历工坊`。本项目没有后端服务，不会上传简历内容。

HTML 版会从 CDN 请求字体与导出库；桌面版使用内置导出库和系统字体，离线可用。对外分享前请自行检查演示数据和真实简历中的个人信息。

## 参与贡献

欢迎提交 Issue 反馈问题、提出模板或排版建议，也欢迎 Pull Request：

1. Fork 本仓库并新建分支；
2. 修改后同时在 `简历工坊.html` 与 `web/index.html` 保持功能一致（桌面版额外保留原生桥接代码）；
3. 至少验证自己改动涉及的模板、色系和 PDF 导出；
4. 提交 Pull Request 并说明改动原因与验证方式。

## English

**Resume Workshop** is a local-first resume builder with five structurally different A4 layouts, six independently switchable color palettes, live pagination, photo support, JSON import/export, and both image-based and selectable-text PDF export. It is available as a standalone HTML file and a Python desktop app for Windows. All editing and exporting happen locally.

## License

本项目基于 [MIT License](LICENSE) 开源。内置第三方库的版权与许可信息见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。
