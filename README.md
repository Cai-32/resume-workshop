# 简历工坊

一个在本地排简历的小工具。左边填内容，右边直接看 A4 效果，可以切换排版模板和配色，也可以导出 PDF。

项目里有两个版本：

- [`简历工坊.html`](简历工坊.html)：单文件网页，双击就能用
- Python 桌面版：用 pywebview 包了一层窗口，导出和导入走系统文件对话框，Windows 下可以打成单个 exe

最早的六个选项只是配色不同，现在版式和配色已经拆开。目前有 5 套模板、6 套色系，可以自由搭配。

![五套模板的预览图](模板预览.png)

预览图里的姓名、学校、联系方式等都是占位内容，仅用来展示排版。

## 现有的模板

| 模板 | 排版方式 |
|---|---|
| 色块经典 | 顶部是渐变姓名牌，下面用浅色底卡放基本信息；经历标题前有一小段圆角竖标记 |
| 侧栏档案 | 左侧是一整条深色个人信息栏，右侧放经历；超过一页时，续页保留精简侧栏 |
| 成长时间轴 | 姓名居中，基本信息排成三列；日期在左，经历沿时间轴展开 |
| 名片横幅 | 顶部是通栏名片式页眉，姓名和联系方式集中在里面，下面的经历用模块卡片展示 |
| 编辑留白 | 大号衬线标题，章节用编号和细线分隔，正文用破折号列点 |

主题色系有：蓝灰经典、深墨商务、墨绿清简、天蓝轻盈、砖红沉稳、黑白极简。也可以自己选主色和标题色。

切换模板只改变排版，切换色系只改变颜色，两者不会互相覆盖。

## 下载

Windows 10（1903 及以上）/ Windows 11 可以直接到 [Releases](https://github.com/Cai-32/resume-workshop/releases/latest) 下载最新版本的 exe。目前只打包了 64 位 Windows 版，不需要安装 Python。

如果只是想看一眼界面，也可以直接打开 [`简历工坊.html`](简历工坊.html)。这个版本会从 CDN 加载字体和导出库，首次打开和导出时需要联网。

## 从源码运行桌面版

需要 Python 3.9 以上、Windows，以及 Edge WebView2 运行时（Windows 11 自带）。

```powershell
git clone https://github.com/Cai-32/resume-workshop.git
cd resume-workshop
python -m pip install -r requirements.txt
python app.py
```

也可以双击 [`启动.bat`](启动.bat)。

## 怎么用

1. 在左侧「填写信息」里写内容。可以增删条目和栏目，拖动左侧的点阵手柄可以调整顺序。
2. 在「设置」里选模板和色系。圆角、矩形宽只影响「色块经典」，其他模板的线型是固定的。
3. 点「导出 PDF」生成图片型 PDF；需要文字可复制时，用「打印」再选系统的 PDF 打印机。
4. 换电脑前可以点「导出数据」保存 JSON，在新电脑上点「导入数据」恢复。

更多细节和打包时可能遇到的问题，都写在 [`使用说明.md`](使用说明.md) 里了。

## 文件结构

```text
.
├─ 简历工坊.html          浏览器直接打开的单文件版本
├─ web/
│  ├─ index.html          Python 桌面版用的页面
│  └─ libs/               离线的 html2canvas 和 jsPDF
├─ app.py                 pywebview 窗口和文件对话框
├─ requirements.txt
├─ hooks/                 PyInstaller hook
├─ 启动.bat / 安装依赖.bat / 打包.bat / 诊断.bat
├─ 模板预览.png
├─ 使用说明.md
├─ CHANGELOG.md
├─ THIRD_PARTY_NOTICES.md
├─ LICENSE
└─ README.md
```

## 自己打包

在 Windows 下双击 [`打包.bat`](打包.bat)，或者参考脚本里的 PyInstaller 命令。打出来的程序在 `dist\简历工坊.exe`。仓库里不提交 exe 和其他构建产物。

## 数据与依赖

简历内容和设置保存在浏览器的 localStorage 或桌面版自己的目录里，没有服务器，也不会把简历发到别的地方。桌面版的数据目录是 `%LOCALAPPDATA%\简历工坊`。

网页版需要联网加载字体、html2canvas 和 jsPDF；桌面版已经带上了 html2canvas 和 jsPDF，也使用系统字体，可以断网使用。

遇到的问题可以直接开 Issue，也欢迎提 PR。第三方组件许可见 [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md)，本项目使用 [MIT License](LICENSE)。
