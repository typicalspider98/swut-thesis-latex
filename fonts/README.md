# 私有字库

使用时保留本目录及文件名，无需将这些文件安装到系统。模板只在需要时嵌入用到的字形。

| 文件 | 用途 |
|---|---|
| FZXBS.ttf | 方正小标宋简体，用于封面固定标题和成果形式 |
| FangSongGB2312.ttf | 仿宋，供 \fangsong 调用 |
| KaiTiGB2312.ttf | 楷体，供 \kaishu 调用 |
| FZCHSJ.ttf | 方正粗黑宋，保留作备用，规范中没有要求正文使用 |

正文和标题优先使用系统宋体、黑体、Times New Roman、Arial。缺少这些字体时，模板沿用原项目的 macOS 或 TeX Live 替代方案。GB2312 字体缺少部分汉字，代码中的中文在检测到宋体和黑体时直接使用宋体，避免丢失日期中的“〇”。

公开版不附第三方字体。请将自己有权使用的字体放回私人项目，勿提交至公共仓库。可参考[方正字体官方页面](https://www.foundertype.com/index.php/FontInfo/index/id/164)。缺少 FZXBS.ttf 时封面会出现提示。
