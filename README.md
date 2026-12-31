<div align="center">

# 山东外国语职业技术大学本科毕业设计报告 LaTeX 模板

**2027 届软件工程专业**

[![Version](https://img.shields.io/badge/version-v0.5.0-1677ff?style=flat-square)](https://github.com/typicalspider98/swut-thesis-latex/releases/tag/v0.5.0)
[![Engine](https://img.shields.io/badge/engine-XeLaTeX-008080?style=flat-square)](#编译器要求)
[![Online](https://img.shields.io/badge/online-TeXPage-1677ff?style=flat-square)](#在线使用)
[![Code License](https://img.shields.io/badge/code%20license-MIT-f5a623?style=flat-square)](LICENSE)

[**下载 v0.5.0 学生用 ZIP**](https://github.com/typicalspider98/swut-thesis-latex/releases/download/v0.5.0/SWUT-Thesis-LaTeX-v0.5.0.zip) ·
[**阅读 main.pdf**](main.pdf) ·
[一页入门](docs/images/readme/preview-quickstart.png) ·
[Gitee 发行版](https://gitee.com/typicalspider/swut-thesis-latex/releases) ·
[Gitee 源码](https://gitee.com/typicalspider/swut-thesis-latex/tree/v0.5.0)

</div>

这份模板依据《2027 届软工毕业设计报告格式模板（12.9）》编写。第一次用 LaTeX，可以把它理解成“写好内容，点击编译，生成 PDF”。模板负责封面、页眉页脚、页码、目录、章号、图表清单和参考文献。你负责项目事实、文字、插图、测试数据和引用。

> **往届入口**　2026 届通用模板已按原提交封存在 [GitHub v0.2.11](https://github.com/typicalspider98/swut-thesis-latex/tree/v0.2.11) 和 [Gitee v0.2.11](https://gitee.com/typicalspider/swut-thesis-latex/tree/v0.2.11)。[旧版使用说明](https://github.com/typicalspider98/swut-thesis-latex/blob/v0.2.11/README.md)、[旧版入门章节](https://github.com/typicalspider98/swut-thesis-latex/blob/v0.2.11/chapters/latex-quickstart.tex)及[往期发行包](https://github.com/typicalspider98/swut-thesis-latex/releases/tag/v0.2.10)仍可查阅。其他专业请先核对本专业要求。

## 第一次使用

1. **先看成品。** 打开 [main.pdf](main.pdf)，第 31 页是 LaTeX 快速上手，第 6 页蓝色文字可以跳到这里。建议把这份 PDF 另存一份，方便边写边查。
2. **编译一次。** 在线上传完整的 `SWUT-Thesis-LaTeX-v0.5.0.zip`。本地使用请解压到新目录，在能看到 `main.tex` 的目录运行 `latexmk main.tex`。主文件始终选 `main.tex`，编译器选 **XeLaTeX**。
3. **换成自己的名字。** 打开 [main.tex](main.tex)，将开头单独一行的 `\swutguidetrue` 改成 `\swutguidefalse`。在 `\studentname{张三}` 中把“张三”换成自己的姓名，重新编译。看到新名字且末页教程消失，说明已进入写作模式。
4. **开始写作。** 在 `main.tex` 替换题目、个人资料、摘要和关键词。再打开 [引言](chapters/00-introduction.tex)，保留 `\swutintroduction`，从下一行开始写。两段之间空一行。完整替换各章、文献、致谢和附录。
5. **检查结果。** 封面出现缺字库的红色提示时，请先看[字体说明](fonts/README.md)。交稿前核对封面类型、目录、交叉引用、签名和打印范围，不要提交阅读版或示例数据。

| `main.tex` 开头的开关 | 编译内容 | 修改位置 |
|---|---|---|
| `\swutguidetrue`（默认） | 阅读版 31 页，含写作规范、图表范例、文献示例和一页入门 | `guide/` 保存讲义，学生无需修改 |
| `\swutguidefalse` | 写作版，初始为 21 页实验室预约示例，改写后页数随内容变化 | `main.tex`、`chapters/` 和 `references.bib` |

## 封面标题怎么选

学校样张保留括号，成果形式写“毕业设计”。模板默认沿用这一写法。如果学院或导师要求仅保留一种类型，就修改 `main.tex` 的 `\thesistype{full}`。这项选择只作用于封面，不改两份声明的原文。

| 命令 | 封面大标题 | 成果形式 |
|---|---|---|
| `\thesistype{full}` | 毕业设计（论文、创作） | 毕业设计 |
| `\thesistype{sheji}` | 毕业设计 | 毕业设计 |
| `\thesistype{lunwen}` | 毕业论文 | 毕业论文 |
| `\thesistype{chuangzuo}` | 毕业创作 | 毕业创作 |

如需单独填写成果形式，在 `\thesistype` 后使用 `\resultform{毕业设计}`。报告题目另用 `\thesistitle{校园实验室预约系统的设计与实现}` 填写，不超过 25 字，不手动断行。封面、正文页眉和 PDF 标题使用同一题目。

在 `\studentname`、`\studentid`、`\studentclass`、`\major`、`\college` 中依次填写姓名、学号、班级全称、专业和学院。单导师写 `\supervisor{李明}`，双导师写 `\supervisor{李明,王晓华}`。封面日期用 `\coverdate{二〇二七年六月}`。声明页请本人手签，`\commitmentdate{}{}{}` 和 `\authorizationdate{}{}{}` 的三个括号依次填实际年、月、日，也可留空手写。

## 文件和常用语法

| 路径 | 用途 |
|---|---|
| [main.tex](main.tex) | 主文件，包含开关、封面资料、中英文摘要、关键词、章节顺序、致谢和附录开关 |
| [chapters/](chapters/) | 引言、第 1～6 章和附录。文件开头有写作提示。`latex-quickstart.tex` 只在阅读模式载入 |
| [guide/](guide/) | 阅读版专用的写作要求、图表、公式和文献著录示例 |
| [assets/](assets/) | 封面标识、示例插图。自己的图片也放在这里 |
| [references.bib](references.bib) | 写作版的文献数据库 |
| [examples/](examples/) | 预约规则和十个可运行的 Python 测试，第四章和附录读取这里的代码 |
| [fonts/](fonts/) | 字库说明和本地字体存放位置 |
| [swutthesis.cls](swutthesis.cls)、[latexmkrc](latexmkrc)、[tools/](tools/) | 版式、自动编译和 macOS 辅助脚本，通常无需改动 |

在 `.tex` 文件里，反斜杠引出命令，花括号放内容。下面两段可以试写在已有一章的正文中。

~~~tex
\section{预约冲突的处理}
两名学生都看见同一个空位。系统应以提交时的状态为准。

第二次提交返回冲突提示，原记录保持不变。% 百分号后面只给作者看
~~~

段落之间空一行即可，普通段落不用 `\paragraph`。`\\` 只强制换行。要显示百分号、下划线和与号，分别写 `\%`、`\_` 和 `\&`。姓名等资料也要保留命令外层的花括号。

### 摘要和关键词写在哪里

在 `main.tex` 的 `\begin{cnabstract}` 与 `\end{cnabstract}` 之间写中文摘要，英文写在 `enabstract` 环境中。每种摘要末尾各保留一条关键词命令。

~~~tex
\cnkeywords{软件工程；实验室管理；预约；功能测试}
\enkeywords{software engineering; lab management; booking; functional testing}
~~~

中文摘要建议 300～500 字，英文摘要建议 200～300 词，使用第三人称，以一般现在时为主。先写业务场景和问题，再写解决方法、完成的功能、可核实的测试结果与应用价值。两种语言中涉及的人数、数量、单位和结论要一致。摘要不放图表、公式或脚注。

关键词选 3～5 个，由大到小排列。中文用全角分号，英文用半角分号和一个空格分隔，最后一个关键词后不加标点。英文专有名词使用正确的大小写。讲义中的关键词演示实验室预约项目的选词方式，正式报告请替换成自己的研究对象和方法。

## 模板预览

<table>
  <tr>
    <td align="center" width="25%">
      <a href="docs/images/readme/preview-cover.png">
        <img src="docs/images/readme/preview-cover.png" alt="论文封面预览">
      </a>
      <br><sub>论文封面</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/images/readme/preview-declaration.png">
        <img src="docs/images/readme/preview-declaration.png" alt="诚信承诺书与版权使用授权声明预览">
      </a>
      <br><sub>承诺书与授权声明</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/images/readme/preview-contents.png">
        <img src="docs/images/readme/preview-contents.png" alt="论文目录预览">
      </a>
      <br><sub>自动生成的目录</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/images/readme/preview-figures.png">
        <img src="docs/images/readme/preview-figures.png" alt="图片和正文排版预览">
      </a>
      <br><sub>图片与正文</sub>
    </td>
  </tr>
</table>

<p align="center">
  点击缩略图可查看原图，完整排版效果请查看
  <a href="main.pdf"><strong>main.pdf</strong></a>。
</p>

### 阅读版页码速查

| 纸张顺序 | 阅读重点 |
|---|---|
| 1～2 | 封面资料、两份声明、签名与日期 |
| 3～4 | 中英文摘要写什么，如何挑选与翻译关键词 |
| 5～7 | 目录、打印说明和图表清单 |
| 8～14 | 引言、技术选型、标题层次、图例、并列分图、三线表、公式和代码 |
| 15～25 | 需求、设计、实现、测试与部署、总结和展望 |
| 26～28 | 不同文献类型的著录示例、文献数量和引用要求 |
| 29～30 | 致谢、附录的选择与编号 |
| 31 | LaTeX 快速上手，写作模式自动移除 |

## 分章写作要点

总字数要求为正文不少于 8000 字。下表为各部分建议篇幅，按各项最低建议值相加只有 7700 字，完成后还要复核正文总量。

| 文件 | 建议字数 | 写作与核对内容 |
|---|---:|---|
| [引言](chapters/00-introduction.tex) | 1000～1500 | 课题来源、行业背景、岗位场景中的具体问题、理论意义和应用价值 |
| [第一章 相关技术与理论基础](chapters/01-technology.tex) | 1000～1500 | 技术栈、版本、选型依据，关键算法或理论在项目中的用途，开发和运行环境 |
| [第二章 系统需求分析](chapters/02-requirements.tex) | 1200～1800 | 技术、经济、操作、法律可行性。角色与 UML 用例图，3～4 个核心用例。非功能指标要可验证，说明数据规模与流转 |
| [第三章 系统设计](chapters/03-design.tex) | 1500～2000 | 重点章。总体架构、模块关系、流程或时序、E-R 图、表结构和索引。接口列出方法、路径、参数、返回值、错误状态与报文。说明身份、权限和数据保护 |
| [第四章 系统实现](chapters/04-implementation.tex) | 1500～2000 | 重点章。项目结构、核心配置、数据初始化。展开至少 3 个核心模块，说明前后端交互，附有注释的代码和真实截图。截图保留地址栏或系统标识。单段代码不超过 30 行，代码总篇幅不超过该节三分之一。选取 1～2 个难点并给出验证结果 |
| [第五章 系统测试与部署](chapters/05-testing.tex) | 1000～1500 | 至少 10 条完整用例。每条写编号、模块、场景、操作步骤、预期结果、实际结果、结论。结论填通过或失败，覆盖异常场景。按需求核对性能、安全及兼容性，提供部署过程与上线验证 |
| [第六章 总结与展望](chapters/06-conclusion.tex) | 500～800 | 归纳个人工作，据实评价结果、局限与下一步计划 |

## 排版和引用

- 正文用空行分段。第一章沿用 `\swutfirstchapter{相关技术与理论基础}`，其余章节使用标准命令。章、节、小节分别用 `\chapter`、`\section`、`\subsection`。括号编号用单层 enumerate，更细的无编号提示可用 `\textbf{文字}`。
- 图在正文首次提及后排入，图题在下。表题在上，三线表用 swuttable 和 swuttabular。跨页表按第五章的 swutlongtable 写一次主标题和标签，在续页使用 `\swutcontinuedcaption` 并重复表头。
- 在图、表的 `\caption` 后添加 `\label`，使用 图~`\ref{fig:architecture}`、表~`\ref{tab:cases}`、式~`\eqref{eq:pass}` 引用。脚注使用 `\footnote{说明文字}`，每页从 1 起算。
- 参考文献用 `\cite{引用键}` 上标引用。按正文首次引用顺序列出，采用 GB/T 7714—2015。总数不少于 15 篇，其中外文不少于 2 篇，教材类不超过 3 部，且不得作为核心创新依据。数量、文种与资料性质需由作者复核。
- 致谢一般控制在一页。附录可选，单个附录也从 A 开始。每个附录均另起一章。

插入自己项目的截图时，把文件放进 assets，再用下列结构。截图应与项目版本一致，避免露出账号、个人资料等敏感内容。

~~~tex
如图~\ref{fig:booking-screen} 所示，页面列出当天的可预约时段。
\begin{figure}[htbp]
  \centering
  \includegraphics[width=.88\linewidth,height=.62\textheight,keepaspectratio]{assets/booking-screen.png}
  \caption{实验室时段选择界面}\label{fig:booking-screen}
\end{figure}
~~~

阅读版的 35 条文献是著录格式范例，未逐条核验书目信息。写作时，请在 [references.bib](references.bib) 填写自己的资料，正文中用 `\cite{codd}` 这类命令标注来源。把 `codd` 换成对应条目的键名，重新编译。未引用的条目不列入文末。引文处出现问号时，先核对键名，再运行完整编译流程。

## 示例和实际提交的区别

项目演示一间实验室、两个时段的预约规则。十条测试对应 [业务函数](examples/booking.py) 和 [验证脚本](examples/verify.py)，仅覆盖本地顺序执行，不代表完整的预约网站已开发、部署或通过验收。可在本目录运行以下命令复核。仅编译报告时无需安装 Python。

~~~sh
python3 examples/verify.py
~~~

第四章和附录用 `\lstinputlisting` 读取源代码。替换代码文件后同步修改行号。移除 examples 目录之前，先移除或修改这些引用。示例图用 TikZ 绘制，可在第二、三章直接编辑。

**示例正文未写满 8000 字。** 姓名、学号、班级、学院、教师、日期均为演示值。正式提交时需换成自己的信息、项目材料、截图、实测结果、参考文献和致谢。不要把模板给出的用户代号、部署计划和示例测试当成自己的项目证据。

## 编译器要求

本项目使用 **XeLaTeX + Biber**。需要 `ctex`、`xeCJK`、`TikZ`、`listings`、`multirow`、`biblatex-gb7714-2015` 等宏包。请保留根目录的 `latexmkrc` 和 `tools/`。下载时优先选择带版本号的学生用 ZIP，主文件直接位于压缩包根目录。平台自动生成的源码压缩包可能多一层外目录，请以 `main.tex` 所在目录作为项目根目录。

## 在线使用

- [TeXPage](https://www.texpage.com/) 进入新项目后导入完整 ZIP，确认主文档为 `main.tex`，编译器为 XeLaTeX。可查看[平台套餐说明](https://www.texpage.com/pricing)了解使用额度。
- [中国科技云论文协同编辑服务](https://latex.cstcloud.cn/) 上传 ZIP 后，在项目设置中选择 XeLaTeX，再执行编译。可查阅[服务介绍](https://www1.cstcloud.cn/resources/452)。
- [Overleaf](https://www.overleaf.com/) 同样以 `main.tex` 为主文件并选 XeLaTeX。如果大量图片或多轮编译超过平台时限，可压缩项目截图或使用本地编译。[平台额度说明](https://docs.overleaf.com/getting-started/free-and-premium-plans/plan-limits)

## 使用界面

保留往届的三张操作截图，便于识别项目文件区、编辑区和 PDF 预览区。图中论文内容与本届示例不同，具体菜单以实际界面为准。

<p align="center">
  <a href="docs/images/readme/texpage-workspace.png">
    <img src="docs/images/readme/texpage-workspace.png" width="95%" alt="TeXPage 中文在线编辑、XeLaTeX 编译与 PDF 预览界面">
  </a>
  <br><sub>TeXPage 项目与 PDF 预览</sub>
</p>

<table>
  <tr>
    <th width="50%">
      <a href="https://latex.cstcloud.cn/">中国科技云论文协同编辑服务（Overleaf）</a>
    </th>
    <th width="50%">TeXstudio 本地编译</th>
  </tr>
  <tr>
    <td>
      <a href="docs/images/readme/overleaf-workspace.png">
        <img src="docs/images/readme/overleaf-workspace.png" alt="基于 Overleaf 的在线编辑与 PDF 预览界面">
      </a>
    </td>
    <td>
      <a href="docs/images/readme/texstudio-workspace.png">
        <img src="docs/images/readme/texstudio-workspace.png" alt="TeXstudio 本地编辑、编译与 PDF 预览界面">
      </a>
    </td>
  </tr>
  <tr>
    <td align="center"><sub>上传发行版 ZIP，选择 XeLaTeX 后在线编译</sub></td>
    <td align="center"><sub>配合 MiKTeX 完成本地编辑、编译和 PDF 预览</sub></td>
  </tr>
</table>

## 本地编译（可选）

### Windows 上使用 MiKTeX 和 TeXstudio

在 Windows 系统中，建议使用 MiKTeX 和 TeXstudio。

- [MiKTeX](https://miktex.org/download) 是 TeX 发行版，提供 XeLaTeX、
  Biber、宏包管理器以及生成 PDF 所需的基础组件。Windows 用户可下载
  **Basic Installer** 完成安装。
- [TeXstudio](https://www.texstudio.org/) 是集成式 LaTeX 编辑器，提供
  语法高亮、命令补全、错误定位、内置 PDF 查看器以及源代码与 PDF
  双向定位等功能。

MiKTeX 负责提供编译器和宏包，TeXstudio 负责编辑源文件并调用编译
工具。TeXstudio 本身不包含完整的 TeX 编译环境，因此应先安装
MiKTeX，再安装 TeXstudio。

完成安装后，建议进行以下配置。

1. 打开 MiKTeX Console，检查并安装可用更新。
2. 在 MiKTeX Console 中启用缺失宏包的自动安装功能。首次编译本模板
   时，MiKTeX 将按需安装 `ctex`、`biblatex` 和
   `biblatex-gb7714-2015` 等宏包。
3. 打开 TeXstudio 的构建设置，将默认编译器设为 **XeLaTeX**，将默认
   参考文献工具设为 **Biber**。
4. 使用 TeXstudio 打开项目根目录中的 `main.tex`，然后执行构建。

如果已经安装并配置好 `latexmk`，也可以在项目根目录通过命令行
完成自动编译。

```powershell
latexmk main.tex
```

部分 MiKTeX Basic 环境没有预装可直接使用的 `latexmk`。此时可依次
运行以下命令，编译结果与自动流程一致。

```powershell
xelatex main.tex
biber main
xelatex main.tex
xelatex main.tex
```

### macOS 上使用 MacTeX 和 TeXstudio

在 macOS 中，建议安装
[MacTeX](https://tug.org/mactex/mactex-download.html) 与
[TeXstudio](https://www.texstudio.org/)。MacTeX 提供完整的 TeX Live、
XeLaTeX、Biber 和 `latexmk`。TeXstudio 用于编辑、构建和 PDF 预览。

1. 安装 MacTeX，完成后重新打开终端和 TeXstudio。
2. 使用 TeXstudio 打开项目根目录中的 `main.tex`。
3. 在 TeXstudio 构建设置中将默认编译器设为 **XeLaTeX**，将参考文献
   工具设为 **Biber**。
4. 执行构建，也可以在项目根目录运行 `latexmk main.tex`。

生成文件为 `main.pdf`。

若 macOS 的通用版 Biber 报 `lipo` 错误，`latexmk main.tex` 会调用 [辅助脚本](tools/biber-macos.sh) 临时提取本机架构的 Biber，运行后清理临时副本。切换模式后若目录仍显示旧信息，可在备份正文后运行 `latexmk -c`，再运行 `latexmk main.tex`。

## 字体获取与本地使用

公开发行包不附带第三方字体。按 [fonts/README.md](fonts/README.md) 说明，将有权使用的字体放到私人项目的 `fonts/` 下。缺少 `FZXBS.ttf` 时仍可预览，封面会标红。补齐后重新编译。Windows 系统字体和 GB2312 字库文件可能不同，使用替代字体会影响字宽和分页。

- [方正公文写作个人版](https://shop.foundertype.com/index.php/AuthOffice/index.html)和[方正小标宋字体页面](https://www.foundertype.com/index.php/FontInfo/index/id/164)提供字体信息和获取入口。
- 微软提供 [FangSong](https://learn.microsoft.com/en-ie/typography/font-list/fangsong) 与 [KaiTi](https://learn.microsoft.com/en-us/typography/font-list/kaiti) 的字体介绍。

## 打印与分发

默认按学校 Word 在本机导出 PDF 的实际位置排版，奇偶页正文左边界相同。若按书面要求采用对称装订，文档类一行可改为 `\documentclass[mirror]{swutthesis}`。切换后请按双面方式检查打印预览，偶数页位置随之改变。

按实际生成的 PDF 页面划分打印范围。封面至图表清单单面打印，引言起另取纸张双面打印，沿长边翻页。页码由模板管理，不必插入空白页。打印建议选择 A4、实际大小。

阅读版的目录按学校样张省略参考文献一项。写作版默认列入参考文献。如需省略该目录项，取消 `main.tex` 中 `\swutbibintocfalse` 行首的注释。无附录时同时注释 `\appendix` 和其后的 `\include{chapters/appendix}`。

详见 [2027 届版式说明](FORMAT-SPEC-v0.5.0.md)和[本版更新记录](RELEASE-NOTES-v0.5.0.md)。学校 Word 原件、签名和私有字库不进入公开项目。代码与原创文档沿用 [MIT 许可证](LICENSE)，校名、标识、学校样图及第三方材料另见 [NOTICE.md](NOTICE.md)。

## 版本记录

- **v0.5.0（2026-12-31）** 升级为 2027 届软件工程毕业设计报告模板。整合逐章写作指导与可编译项目示例，增加一页 LaTeX 入门和四种封面标题，更新示例 PDF、预览及分发包。2026 届最后一次提交以 `v0.2.11` 保留。
- **v0.2.11（2026-09-20）**：修复封面信息区取值字距被拉开的问题。此前
  学生姓名、学院、专业和指导教师等短取值放在固定宽度的居中栏中时，
  会触发 xeCJK 的弹性字符间胶，出现“张 涛”式的字间空隙；现在该胶固定
  为自然宽度，封面取值与 Word 版式一致逐字紧排，栏位、下划线和行距
  均保持不变。
- **v0.2.10（2026-07-29）**：将正文与后续代码段之间的距离恢复为约一行
  正文行距，避免代码块上方出现过宽留白；更新 README 中的最新 PDF
  预览和发行版下载入口，并补充 macOS 下 MacTeX + TeXstudio 的本地
  编译说明。
- **v0.2.9（2026-07-29）**：进一步收紧双指导教师姓名的行距，使第二位
  教师姓名上移并与封面下划线保持更清晰的间隙。
- **v0.2.8（2026-07-29）**：优化封面信息区的垂直对齐，使学生姓名、
  学号、学院、专业及指导教师更靠近各自下划线，并保持双导师姓名的
  紧凑行距。
- **v0.2.7（2026-07-29）**：放宽大图在页面顶部与后续正文共同排版的
  浮动比例；当前页空间不足时，图片或表格可移至下一页顶部，后续正文
  接排在其下方，不再无故推迟到第三页，同时仍保持图表与正文的源文件
  顺序。
- **v0.2.6（2026-07-29）**：代码块恢复为正文流中的可跨页环境，长代码
  自动连续换页，不再被拆成居中的半页浮动块；统一代码块与前后正文
  的间距。
- **v0.2.5（2026-07-29）**：取消图表清单中由空章节累计产生的额外
  章间空行，图清单与表清单之间统一保留一行间距；浮动图片单独占页
  时从正文版心顶部开始排列，不再垂直居中。
- **v0.2.4（2026-07-29）**：修复全局 `Scale=MatchLowercase` 导致中西文
  字体被自动缩小的问题，统一按 `Scale=1` 输出学校 Word 模板规定的
  物理字号；摘要标题、关键词、正文及页眉页脚不再因字体字面高度而
  产生额外缩放；修复目录点线在页码盒中重复绘制造成的间距异常，
  并使末尾点线紧贴页码；“（1）”列表序号后保留一个正常半角字间，
  条目续行回到正文版心左边界，不再产生列表内部悬挂缩进；
  收紧双导师姓名行距，并保持姓名与下划线的视觉留白。
- **v0.2.3（2026-07-28）**：更正学校英文名称；将快速上手调整为第一章，
  依据学校 Word 模板重写中英文摘要和正文写作提示；增加字体回退的
  PDF 可见提醒，统一页眉为宋体五号、单倍行距；补充 MiKTeX 手动编译
  流程；公开仓库移除学校 Word 原始模板，并完善发行 ZIP 中的 README
  图片和忽略规则。
- **v0.2.2（2026-07-27）**：重构 XeLaTeX 字体初始化流程，避免 CTeX
  默认中文字体与模板字体重复加载，复用西文字体探测结果；保持原有
  用户命令、字体选择和 PDF 版式不变，降低在线平台和本地环境中每轮
  编译的初始化开销。
- **v0.2.1（2026-07-27）**：补充诚信承诺书和版权使用授权声明的日期
  命令，支持直接填写或留空手写；隐藏声明页签名提示文字，微调封面
  信息栏线条，并补充方正字体的官方获取与本地放置说明；增加 GitHub
  Release 下载入口。
- **v0.2.0（2026-07-24）**：完善封面、声明、摘要、目录、图表、公式、
  参考文献、致谢和附录；补充模板快速上手章节，统一代码块排版和分页
  行为；明确 XeLaTeX 编译要求和在线平台使用方式，清理已知的 xeCJK
  字体重定义警告，并更新公开格式基线说明；提供可直接导入 Overleaf
  和中国科技云论文协同编辑服务的 ZIP 发行包。
- **v0.1**：完成项目框架和 Word 模板主要版式规则的初步实现。

本项目从 v0.2.0 起遵循
[语义化版本 2.0.0](https://semver.org/lang/zh-CN/)；主版本号为 0
表示模板仍处于持续完善阶段。
