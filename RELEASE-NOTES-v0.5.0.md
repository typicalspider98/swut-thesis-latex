# v0.5.0 · 2027 届软件工程毕业设计报告模板

本版依据 2027 届软工毕业设计报告 Word 样张更新。请下载附件 **SWUT-Thesis-LaTeX-v0.5.0.zip**。解压后直接打开 `main.pdf`，第 31 页为 LaTeX 快速上手。在线编辑器请导入完整 ZIP，指定主文件 `main.tex` 和编译器 XeLaTeX。本地运行 `latexmk main.tex`。

## 本版更新

- 加入两种模式。默认阅读版逐章讲解摘要、关键词、引言、六章正文、图表、文献、致谢与附录。将 `main.tex` 开头的 `\swutguidetrue` 改为 `\swutguidefalse`，即可开始改写实验室预约项目示例，讲义与入门页自动移除。
- 封面采用样张校徽和手写校名，恢复班级信息。默认 `\thesistype{full}` 保留“毕业设计（论文、创作）”。如学院要求单选，改用 `sheji`、`lunwen` 或 `chuangzuo`，成果形式随之更新。
- 更新声明、目录、图表清单、文献及附录版式，保留参考图表和代码示例。增加可运行的预约测试，以及学生可直接照着修改的源文件注释。
- 保留往届平台介绍、操作截图及更新历史。更新 README、PDF 预览、字体说明和本地编译配置。

## 使用前请注意

公开包不附第三方字体、学校 Word 原件或签名。封面出现红色提示时，按 `fonts/README.md` 补齐有权使用的字体。示例未达到正文 8000 字要求，姓名、题目、插图、测试数据和引文都需要替换。

2026 届最后一次提交已原样保留在 [GitHub v0.2.11](https://github.com/typicalspider98/swut-thesis-latex/tree/v0.2.11) 与 [Gitee v0.2.11](https://gitee.com/typicalspider/swut-thesis-latex/tree/v0.2.11)。已开始使用旧版写作的同学，请先备份工程，再按本届要求逐章迁移，不要直接覆盖自己的源文件。
