\NeedsTeXFormat{LaTeX2e}[2020/10/01]
\ProvidesClass{swutthesis}[2026/12/31 v0.5.0 SWUT 2027 software engineering report]

% ============================================================================
% Internal implementation of the SWUT undergraduate thesis template.
% Students normally edit main.tex and chapters/*.tex, not this class file.
% Dimensions copied from Word are written in bp (PostScript points).
% ============================================================================

% ----------------------------------------------------------------------------
% 1. Engine, base class and dependencies
% ----------------------------------------------------------------------------
\RequirePackage{iftex}
\ifXeTeX\else
  \ClassError{swutthesis}
    {This class requires XeLaTeX}
    {Please compile with xelatex.}
\fi

\newif\ifswut@mirror
\DeclareOption{mirror}{\swut@mirrortrue}
\ProcessOptions\relax
\LoadClass[a4paper,UTF8,zihao=-4,twoside,openany,fontset=none]{ctexbook}

% Page geometry, at the PDF point resolution of Word for Mac.
\RequirePackage{geometry}
\geometry{
  papersize={595.20bp,841.92bp},
  top=70.87bp,bottom=56.69bp,
  inner=70.80bp,outer=56.64bp,
  headheight=15pt,headsep=-0.20bp,footskip=12.12bp
}
% Word's PDF uses a constant left binding margin. Optional mirrored printing.
\ifswut@mirror\else\geometry{asymmetric}\fi

% Fonts and graphics
\RequirePackage{fontspec}
\RequirePackage{xeCJK}
\RequirePackage{graphicx}
\RequirePackage{tikz}

% Paragraphs, headings and navigation
\RequirePackage{setspace}
\RequirePackage{indentfirst}
\RequirePackage{fancyhdr}
\RequirePackage{tocloft}

% Figures, tables, mathematics and lists
\RequirePackage{caption}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage{longtable}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{mathtools}
\RequirePackage{enumitem}
\RequirePackage{perpage}
\RequirePackage{etoolbox}
\RequirePackage{placeins}

% Code, links and bibliography
\RequirePackage{xcolor}
\RequirePackage{listings}
\RequirePackage{hyperref}
\RequirePackage{bookmark}
\RequirePackage[
  backend=biber,
  style=gb7714-2015,
  sorting=none,
  giveninits=true,
  url=true,
  doi=true
]{biblatex}

% ----------------------------------------------------------------------------
% 2. Font selection and fallbacks
% ----------------------------------------------------------------------------
% Word point sizes must remain physical point sizes in the generated PDF.
% MatchLowercase silently shrinks Times New Roman and the selected CJK fonts,
% so a nominal 15 bp abstract heading is rendered smaller than the 15 pt Word
% reference. Keep every document font unscaled unless a family explicitly
% requests a different scale.
\defaultfontfeatures{Ligatures=TeX,Scale=1}

% Western fonts: prefer the fonts named by the Word specification, then use
% metrically compatible TeX Live fonts.  Cache the Times New Roman probe
% because the same decision is reused for the page-number family.
\newif\ifswut@hastimesnewroman
\newif\ifswut@westernfontfallback
\IfFontExistsTF{Times New Roman}
  {\swut@hastimesnewromantrue}
  {
    \swut@hastimesnewromanfalse
    \swut@westernfontfallbacktrue
  }
\ifswut@hastimesnewroman
  \setmainfont{Times New Roman}
\else
  \setmainfont{TeX Gyre Termes}
\fi
\IfFontExistsTF{Arial}
  {\setsansfont{Arial}}
  {
    \setsansfont{TeX Gyre Heros}
    \swut@westernfontfallbacktrue
  }
% Keep ASCII quotes literal in source code.
\defaultfontfeatures{Scale=1}
\IfFontExistsTF{Courier New}
  {\setmonofont{Courier New}}
  {\setmonofont{TeX Gyre Cursor}}
\defaultfontfeatures{Ligatures=TeX,Scale=1}
% Keep a dedicated Times New Roman family for the 10.5 pt page number.
\ifswut@hastimesnewroman
  \newfontfamily\swutpagefont[Scale=1]{Times New Roman}
\else
  \newfontfamily\swutpagefont[Scale=1]{TeX Gyre Termes}
\fi

% Load exactly one complete Chinese font set.  ctexbook is loaded with
% fontset=none above, so it does not initialize a platform default that would
% immediately be replaced here.  One probe selects the Windows set, a second
% selects the macOS set, and TeX Live's Fandol set is the portable fallback.
\newif\ifswut@windowscjk
\newif\ifswut@maccjk
\newif\ifswut@cjkfontfallback
\IfFontExistsTF{SimSun}
  {\IfFontExistsTF{SimHei}{\swut@windowscjktrue}{}}
  {
    \IfFontExistsTF{STSong}
      {\swut@maccjktrue}
      {}
  }

\ifswut@windowscjk
  \setCJKmainfont[AutoFakeBold=2.5]{SimSun}
  \setCJKsansfont[AutoFakeBold=2.5]{SimHei}
  % The system can have SimSun without FangSong. CJK in code uses
  % full-width SimSun so e.g. U+3007 is not lost in a GB2312 font.
  \setCJKmonofont{SimSun}
  \newCJKfontfamily\swutheaderfont[Scale=1]{SimSun}
  \IfFileExists{fonts/FangSongGB2312.ttf}
    {\setCJKfamilyfont{zhfs}[Path={fonts/}]{FangSongGB2312.ttf}}
    {\setCJKfamilyfont{zhfs}{FangSong}}
  \IfFileExists{fonts/KaiTiGB2312.ttf}
    {\setCJKfamilyfont{zhkai}[Path={fonts/}]{KaiTiGB2312.ttf}}
    {\setCJKfamilyfont{zhkai}{KaiTi}}
\else
  \ifswut@maccjk
    \setCJKmainfont[AutoFakeBold=2.5]{STSong}
    \setCJKsansfont[AutoFakeBold=2.5]{STHeiti}
    \setCJKmonofont{STFangsong}
    \newCJKfontfamily\swutheaderfont[Scale=1]{STSong}
    \IfFileExists{fonts/FangSongGB2312.ttf}
      {\setCJKfamilyfont{zhfs}[Path={fonts/}]{FangSongGB2312.ttf}}
      {\setCJKfamilyfont{zhfs}{STFangsong}}
    \IfFileExists{fonts/KaiTiGB2312.ttf}
      {\setCJKfamilyfont{zhkai}[Path={fonts/}]{KaiTiGB2312.ttf}}
      {\setCJKfamilyfont{zhkai}{Kaiti SC}}
  \else
    \swut@cjkfontfallbacktrue
    \setCJKmainfont[AutoFakeBold=2.5]{FandolSong-Regular}
    \setCJKsansfont[AutoFakeBold=2.5]{FandolHei-Regular}
    \setCJKmonofont{FandolFang-Regular}
    \newCJKfontfamily\swutheaderfont[Scale=1]{FandolSong-Regular}
    \IfFileExists{fonts/FangSongGB2312.ttf}
      {\setCJKfamilyfont{zhfs}[Path={fonts/}]{FangSongGB2312.ttf}}
      {\setCJKfamilyfont{zhfs}{FandolFang-Regular}}
    \IfFileExists{fonts/KaiTiGB2312.ttf}
      {\setCJKfamilyfont{zhkai}[Path={fonts/}]{KaiTiGB2312.ttf}}
      {\setCJKfamilyfont{zhkai}{FandolKai-Regular}}
  \fi
\fi
\providecommand{\songti}{\CJKfamily{\CJKrmdefault}}
\providecommand{\heiti}{\CJKfamily{\CJKsfdefault}}
\providecommand{\fangsong}{\CJKfamily{zhfs}}
\providecommand{\kaishu}{\CJKfamily{zhkai}}
% The Founder title font is loaded directly from the private project without
% installation. If it is missing, compilation continues but the PDF carries a
% visible reminder so a fallback-font draft is not submitted accidentally.
\newif\ifswut@schoolfontfallback
\IfFileExists{fonts/FZXBS.ttf}
  {
    \swut@schoolfontfallbackfalse
    \newCJKfontfamily\swutschoolfont[Path={fonts/},Scale=1]{FZXBS.ttf}
  }
  {
    \swut@schoolfontfallbacktrue
    \newcommand{\swutschoolfont}{\songti}
    \ClassWarningNoLine{swutthesis}
      {FZXBS.ttf not found; the fixed cover heading uses a fallback font}
  }

% ----------------------------------------------------------------------------
% 3. PDF options and document-wide paragraph defaults
% ----------------------------------------------------------------------------
\hypersetup{
  unicode=true,
  hypertexnames=false,
  colorlinks=false,
  pdfborder={0 0 0},
  bookmarksnumbered=true,
  bookmarksopen=true
}

% Word's 1.5-line paragraphs are snapped to its 317-twip document grid.
% With the 12 bp body font this renders at about 23.4 bp baseline-to-baseline,
% rather than setspace's default onehalfspacing value of about 17.9 bp.
\setstretch{1.62080}
% CTeX applies its default spacing at the start of the document.
\newcommand{\swut@bodyglue}{%
  \xeCJKsetup{PunctStyle=plain,CJKglue={\hskip -.010bp plus .045em minus .026em}}}
\AddToHook{begindocument/end}{\swut@bodyglue}
\setlength{\parindent}{2em}
\setlength{\parskip}{0pt}
% Lists use the body baseline without an additional blank strip between items.
% Keep the normal top/bottom separation so a list remains distinct from prose.
\setlist[enumerate,itemize]{
  topsep=0pt,
  itemsep=0pt,
  parsep=0pt,
  partopsep=0pt
}
\setlist[enumerate,1]{
  label=（\arabic*）,
  labelindent=2em,
  leftmargin=0pt,
  itemindent=*,
  labelsep=0.25em,
  align=left
}
% The table of contents ends at the third heading level
% (chapter, section and subsection). Parenthesized numbers belong to lists.
\setcounter{secnumdepth}{2}
\setcounter{tocdepth}{2}
\emergencystretch=2em
\raggedbottom

% ----------------------------------------------------------------------------
% 4. Public metadata commands
% ----------------------------------------------------------------------------
% These commands form the stable user-facing API used in main.tex.
% \thesistitle is the canonical title for headers/bookmarks. The cover-only
% title may contain explicit line breaks; the optional subtitle is separate.
\newcommand{\swut@title}{}
\newcommand{\swut@covertitle}{}
\newcommand{\swut@subtitle}{}
\newcommand{\swut@author}{}
\newcommand{\swut@studentid}{}
\newcommand{\swut@class}{}
\newcommand{\swut@resultform}{毕业设计}
\newcommand{\swut@college}{}
\newcommand{\swut@major}{}
\newcommand{\swut@date}{二〇二七年六月}
\newcommand{\swut@commitmentyear}{}
\newcommand{\swut@commitmentmonth}{}
\newcommand{\swut@commitmentday}{}
\newcommand{\swut@authorizationyear}{}
\newcommand{\swut@authorizationmonth}{}
\newcommand{\swut@authorizationday}{}

\newcommand{\thesistitle}[1]{%
  \gdef\swut@title{#1}%
  \gdef\swut@covertitle{#1}%
  \title{#1}}
\newcommand{\coverthesistitle}[1]{\gdef\swut@covertitle{#1}}
\newcommand{\thesissubtitle}[1]{\gdef\swut@subtitle{#1}}
\newcommand{\studentname}[1]{\gdef\swut@author{#1}\author{#1}}
\newcommand{\studentid}[1]{\gdef\swut@studentid{#1}}
\newcommand{\studentclass}[1]{\gdef\swut@class{#1}}
\newcommand{\resultform}[1]{\gdef\swut@resultform{#1}}
% The Word model uses the full heading. Choose a short form only when requested.
\newcommand{\swut@fullheading}{%
      \swut@at{84.67}{238.32}{\swutschoolfont\fontsize{36bp}{43.2bp}\selectfont
         毕\kern4bp业\kern4bp设\kern4bp计\kern4bp（\kern4bp论\kern4bp文\kern4bp、\kern4bp创\kern4bp作\kern4bp）}%
}
\newcommand{\swut@coverheading}{\swut@fullheading}
\newcommand{\swut@shorttype}[2]{%
  \resultform{#1}%
  \gdef\swut@coverheading{\swut@center{304.68}{238.32}{%
    \swutschoolfont\fontsize{36bp}{43.2bp}\selectfont 毕\kern4bp业\kern4bp#2}}}
\ExplSyntaxOn
\NewDocumentCommand{\thesistype}{m}{
  \str_case:nnF {#1}{
    {full}{\gdef\swut@coverheading{\swut@fullheading}\resultform{毕业设计}}
    {sheji}{\swut@shorttype{毕业设计}{设\kern4bp计}}
    {lunwen}{\swut@shorttype{毕业论文}{论\kern4bp文}}
    {chuangzuo}{\swut@shorttype{毕业创作}{创\kern4bp作}}
  }{\ClassError{swutthesis}{Unknown~thesis~type:~#1}
    {Choose~full,~sheji,~lunwen~or~chuangzuo.}}
}
\ExplSyntaxOff
\newcommand{\college}[1]{\gdef\swut@college{#1}}
\newcommand{\major}[1]{\gdef\swut@major{#1}}
\newcommand{\coverdate}[1]{\gdef\swut@date{#1}\date{#1}}
\newcommand{\commitmentdate}[3]{%
  \gdef\swut@commitmentyear{#1}%
  \gdef\swut@commitmentmonth{#2}%
  \gdef\swut@commitmentday{#3}}
\newcommand{\authorizationdate}[3]{%
  \gdef\swut@authorizationyear{#1}%
  \gdef\swut@authorizationmonth{#2}%
  \gdef\swut@authorizationday{#3}}

% \supervisor accepts one name or a comma-separated pair. Chinese semicolons
% and enumeration commas are normalized as separators as a convenience.
% Two-character names receive one ideographic character of internal spacing;
% names of any other length are left unchanged.
\ExplSyntaxOn
\clist_new:N \g_swut_supervisor_clist
\NewDocumentCommand{\supervisor}{m}
  {
    \tl_set:Nn \l_tmpa_tl {#1}
    \tl_replace_all:Nnn \l_tmpa_tl {；} {,}
    \tl_replace_all:Nnn \l_tmpa_tl {、} {,}
    \tl_replace_all:Nnn \l_tmpa_tl {，} {,}
    \clist_gset:Nx \g_swut_supervisor_clist {\tl_use:N \l_tmpa_tl}
    \int_compare:nNnT
      {\clist_count:N \g_swut_supervisor_clist} > {2}
      {
        \ClassWarning{swutthesis}
          {More~than~two~supervisors~were~provided;
           ~the~cover~is~designed~for~at~most~two}
      }
  }

\cs_new_protected:Npn \swut_format_supervisor_name:n #1
  {
    \tl_set:Nn \l_tmpa_tl {#1}
    \tl_trim_spaces:N \l_tmpa_tl
    \regex_replace_all:nnN {\s+} {} \l_tmpa_tl
    \int_compare:nNnTF {\tl_count:N \l_tmpa_tl} = {2}
      {
        \tl_item:Nn \l_tmpa_tl {1}
        \hspace{1em}
        \tl_item:Nn \l_tmpa_tl {2}
      }
      {\tl_use:N \l_tmpa_tl}
  }

\NewDocumentCommand{\swutformatsupervisors}{}
  {
    \bool_set_true:N \l_tmpa_bool
    \clist_map_inline:Nn \g_swut_supervisor_clist
      {
        \bool_if:NTF \l_tmpa_bool
          {\bool_set_false:N \l_tmpa_bool}
          {\hspace{2em}}
        \swut_format_supervisor_name:n {##1}
      }
  }
\cs_new_protected:Npn \swut@checkcover
  {
    \tl_set:Nx \l_tmpa_tl { \exp_not:o{\swut@title} }
    \regex_replace_all:nnN {\s+} {} \l_tmpa_tl
    \int_compare:nNnT {\tl_count:N \l_tmpa_tl} > {25}
      {\ClassWarningNoLine{swutthesis}{Title~exceeds~25~characters;~check~the~cover}}
    \tl_if_empty:NF \swut@subtitle
      {\ClassWarningNoLine{swutthesis}{The~2027~format~normally~omits~the~subtitle}}
    \tl_if_empty:NT \swut@class
      {\ClassWarningNoLine{swutthesis}{Missing~student~class;~set~\string\studentclass}}
  }
\ExplSyntaxOff

% ----------------------------------------------------------------------------
% 5. Cover and declaration pages
% ----------------------------------------------------------------------------
% All coordinates are measured from the upper left of the exported Word page.
% With the guide flag off all cover fields are populated from main.tex.
\newif\ifswutguide
\newcommand{\swut@at}[3]{%
  \node[anchor=base west] at ([xshift=#1bp,yshift=-#2bp]current page.north west) {#3};}
\newcommand{\swut@center}[3]{%
  \node[anchor=base] at ([xshift=#1bp,yshift=-#2bp]current page.north west) {#3};}
\newcommand{\swut@coverrow}[5][187.92]{%
  \swut@at{108.24}{#4}{\heiti\sffamily\fontsize{15bp}{18bp}\selectfont #2}%
  \swut@center{347.28}{#4}{\heiti\sffamily\fontsize{15bp}{18bp}\selectfont #3}%
  \draw[line width=1.44bp] ([xshift=#1bp,yshift=-#5bp]current page.north west) --
    ([xshift=506.64bp,yshift=-#5bp]current page.north west);}
\newsavebox{\swut@covertitlebox}
\renewcommand{\maketitle}{%
  \ifswutguide\else\swut@checkcover\fi
  \begin{titlepage}
    \thispagestyle{empty}
    \sbox{\swut@covertitlebox}{\parbox[c]{332bp}{%
      \centering\setstretch{1}%
      \setlength{\parindent}{0pt}\setlength{\parskip}{0pt}%
      \heiti\sffamily\fontsize{22bp}{36bp}\selectfont
      \swut@covertitle\par
      \ifx\swut@subtitle\@empty\else\swut@subtitle\par\fi
    }}%
    \begin{tikzpicture}[remember picture,overlay,inner sep=0pt,outer sep=0pt]
      \xeCJKsetup{PunctStyle=plain,CJKglue={\hskip 0pt}}
      % Two original PNG files from word/media, without resampling.
      \node[anchor=north west] at ([xshift=105.75bp,yshift=-94.924bp]current page.north west)
        {\includegraphics[width=89.114bp,height=83.450bp]{assets/emblem.png}};
      \node[anchor=north west] at ([xshift=194.864bp,yshift=-125.650bp]current page.north west)
        {\includegraphics[width=308.870bp,height=29.946bp]{assets/school-name.png}};
      \swut@coverheading
      \swut@at{187.67}{295.22}{\swutschoolfont\fontsize{22bp}{33bp}\selectfont
         \xeCJKsetup{CJKglue={\hskip 4bp}}成果形式\kern4bp：\swut@resultform}
      \swut@at{98.57}{402.92}{\heiti\sffamily\fontsize{22bp}{33bp}\selectfont 题\hspace{22bp}目}
      \ifswutguide
        \swut@at{241.47}{348.52}{\heiti\sffamily\fontsize{22bp}{33bp}\selectfont
           {\ifswut@windowscjk\fontspec{SimHei}\fi ××\kern0pt不得超过}\kern5.50bp25\kern5.50bp{\ifswut@windowscjk\fontspec{SimHei}\fi 字\kern0pt××}}
        \swut@at{190.56}{466.82}{\color{blue}\heiti\fontsize{12bp}{18bp}\selectfont
          说明：一般不添加副标题}
      \else
        \node at ([xshift=358.25bp,yshift=-395.03bp]current page.north west)
          {\usebox{\swut@covertitlebox}};
      \fi
      \swut@coverrow{学生姓名：}{\swut@author}{514.52}{528.24}
      \swut@coverrow{学\hspace{30bp}号：}{\swut@studentid}{552.92}{566.64}
      \swut@coverrow{班\hspace{30bp}级：}{\swut@class}{591.12}{605.04}
      \swut@coverrow{专\hspace{30bp}业：}{\swut@major}{629.52}{643.44}
      \swut@coverrow{学\hspace{30bp}院：}{\swut@college}{667.92}{681.60}
      \swut@coverrow[187.20]{指导教师：}{\ifswutguide
        \ifswut@windowscjk\fontspec{SimHei}\fi XXX\kern15bp XXX\else\swutformatsupervisors\fi}{706.32}{720.00}
      \swut@center{304.68}{761.52}{\heiti\sffamily\fontsize{15bp}{22.5bp}\selectfont
        \ifswutguide 二〇\hspace{22.5bp}年\hspace{22.5bp}月\else\swut@date\fi}
      \ifswut@schoolfontfallback
        \swut@center{304.68}{325}{\color{red}\songti\fontsize{9bp}{11bp}\selectfont
        缺少方正小标宋简体，请补齐 \texttt{fonts/FZXBS.ttf} 后重新编译。}
      \fi
      \ifswut@cjkfontfallback
        \node[anchor=north,inner sep=0pt,text=red!80!black]
          at ([yshift=-779bp]current page.north)
          {{\songti\rmfamily\fontsize{8.5bp}{10.5bp}\selectfont
            字体提示：未检测到学校版式使用的宋体、黑体等 Windows 中文字体，
            当前已使用系统或 Fandol 字体回退。}};
      \fi
      \ifswut@westernfontfallback
        \node[anchor=north,inner sep=0pt,text=red!80!black]
          at ([yshift=-792bp]current page.north)
          {{\songti\rmfamily\fontsize{8.5bp}{10.5bp}\selectfont
            字体提示：未检测到 Times New Roman 或 Arial，
            当前西文已使用 TeX Gyre 字体回退。}};
      \fi
    \end{tikzpicture}
    \null
  \end{titlepage}
}

\newcommand{\swutblankpage}{%
  \clearpage
  \thispagestyle{empty}
  \null
  \clearpage
}

% The wording and eight line breaks in the two declarations are fixed.
\newcommand{\swut@sign}[7]{%
  \swut@at{317.28}{#1}{作者签名：}
  \ifswutguide
    \swut@at{392.84}{#1}{\color{red}\fontsize{11.76bp}{14bp}\selectfont\raisebox{.20bp}{\scalebox{1.069}[1]{（手签）（完稿请删除）}}}
  \fi
  \swut@at{317.28}{#3}{日\hspace{24bp}期：}
  \swut@at{388.08}{#3}{\ifswutguide 20\else\makebox[36bp]{#5}\fi}
  \swut@at{424.08}{#3}{年}
  \swut@center{451.08}{#3}{#6}
  \swut@at{466.08}{#3}{月}
  \swut@center{496.08}{#3}{#7}
  \swut@at{514.08}{#3}{日}
  \draw[line width=.48bp] ([xshift=382.56bp,yshift=-#2bp]current page.north west)
    -- ++(156bp,0pt);
  \draw[line width=.48bp] ([xshift=388.08bp,yshift=-#4bp]current page.north west)
    -- ++(36bp,0pt) ++(12bp,0pt) -- ++(30bp,0pt) ++(12bp,0pt) -- ++(36bp,0pt);
}
\newcommand{\makecopyrightstatements}{%
  \clearpage\thispagestyle{empty}
  \begin{tikzpicture}[remember picture,overlay,inner sep=0pt,outer sep=0pt]
    \songti\rmfamily\fontsize{12bp}{23.34bp}\selectfont
    \xeCJKsetup{PunctStyle=plain,CJKglue={\hskip 0pt}}
    \swut@at{267.17}{85.92}{\heiti\fontsize{15bp}{18bp}\selectfont 诚信承诺书}
    \swut@at{94.8}{130.32}{本人郑重声明：\kern-0.062bp所呈交的毕业设计\kern-0.062bp（论文、\kern-0.062bp创作）\kern-0.062bp是本人在指导教师的指导下独立开}
    \swut@at{70.8}{153.62}{展工作所取得的成果。\kern-3.062bp尽我所知，\kern-3.062bp除了文中特别加以标注和致谢的内容外，\kern-3.062bp本毕业设计\kern-3.062bp（论}
    \swut@at{70.8}{176.92}{文、\kern-3.062bp创作）\kern-3.062bp不包含任何其他个人或集体已经发表或撰写的成果作品。\kern-3.062bp对本毕业设计\kern-3.062bp（论文、}
    \swut@at{70.8}{200.42}{创作）所涉及的研究工作作出贡献的其他个人和集体，均已在文中以明确方式标明。}
    \swut@sign{253.92}{274.80}{308.12}{309.60}{\swut@commitmentyear}{\swut@commitmentmonth}{\swut@commitmentday}
    \swut@at{244.67}{375.62}{\heiti\fontsize{15bp}{18bp}\selectfont 版权使用授权声明}
    \swut@at{94.8}{420.02}{本人授权山东外国语职业技术大学，\kern-0.062bp将本人毕业设计\kern-0.062bp（论文、\kern-0.062bp创作）\kern-0.062bp的全部或部分内}
    \swut@at{70.8}{443.32}{容编入有关数据库进行检索；\kern-0.062bp有权保留毕业设计\kern-0.062bp（论文、\kern-0.062bp创作）\kern-0.062bp相关材料并向国家主管部}
    \swut@at{70.8}{466.52}{门或其指定机构送交其电子版和纸质版，\kern-0.083bp允许其被查阅和借阅；\kern-0.083bp有权采用影印、\kern-0.084bp缩印或扫}
    \swut@at{70.8}{490.12}{描等复制手段保存、汇编。}
    \swut@sign{543.62}{564.48}{597.82}{599.28}{\swut@authorizationyear}{\swut@authorizationmonth}{\swut@authorizationday}
  \end{tikzpicture}
  \null\clearpage
}

% ----------------------------------------------------------------------------
% 6. Page styles and matter transitions
% ----------------------------------------------------------------------------
% Front matter has page numbers only; main/back matter also show the thesis
% title in the running header.
\newcommand{\swut@pagenumber}{%
  \swutpagefont\fontsize{10.5bp}{10.5bp}\selectfont\thepage}
\newcommand{\swut@runningheader}{%
  \begingroup
  \setstretch{1}%
  \rmfamily\swutheaderfont\fontsize{10.5bp}{10.5bp}\selectfont
  \swut@title
  \endgroup}

\newcommand{\swut@frontstyle}{%
  \fancyhf{}\renewcommand{\headrulewidth}{0pt}
  \fancyfoot[C]{\swut@pagenumber}}
\newcommand{\swut@mainstyle}{%
  \fancyhf{}
  \fancyhead[C]{%
    \makebox[0pt]{\raisebox{-.5bp}[0pt][0pt]{\swut@runningheader}}%
    \makebox[0pt]{\raisebox{-5.25bp}[0pt][0pt]{\rule{\dimexpr\headwidth+2.88bp\relax}{.72bp}}}}
  \fancyfoot[C]{\swut@pagenumber}
  \renewcommand{\headrulewidth}{0pt}}
\fancypagestyle{swut-front}{\swut@frontstyle}
\fancypagestyle{swut-main}{\swut@mainstyle}
\newcommand{\swut@setfrontplain}{\fancypagestyle{plain}{\swut@frontstyle}}
\newcommand{\swut@setmainplain}{\fancypagestyle{plain}{\swut@mainstyle}}

\renewcommand{\frontmatter}{%
  \clearpage
  \@mainmatterfalse
  \pagenumbering{roman}
  \pagestyle{swut-front}
  \swut@setfrontplain
}

\renewcommand{\mainmatter}{%
  \clearpage
  \@mainmattertrue
  \setlength{\topskip}{13.36bp}
  \pagenumbering{arabic}
  \pagestyle{swut-main}
  \swut@setmainplain
}

\renewcommand{\backmatter}{%
  \clearpage
  \@mainmatterfalse
  \pagestyle{swut-main}
  \swut@setmainplain
}

\let\swut@originalappendix\appendix
\renewcommand{\appendix}{%
  \clearpage
  \@mainmattertrue
  \swut@originalappendix
  \ctexset{chapter/aftername={\hspace{7.08bp}},chapter/beforeskip=15.94bp,chapter/afterskip=14.92bp}%
  \pagestyle{swut-main}
  \swut@setmainplain
}

% ----------------------------------------------------------------------------
% 7. Heading hierarchy
% ----------------------------------------------------------------------------
% A single measured gap is shared by all heading number/title combinations.
\newlength{\swut@headingnumbergap}
\setlength{\swut@headingnumbergap}{4.16bp}
\newcommand{\swut@headingnumberseparator}{%
  \hspace{\swut@headingnumbergap}}
\ctexset{
  chapter = {
    name = {第,章},
    number = \chinese{chapter},
    aftername = \swut@headingnumberseparator,
    format = \setstretch{1}\centering\heiti\sffamily
      \fontsize{15bp}{22.5bp}\selectfont,
    beforeskip = 15.83bp,
    afterskip = 15.12bp,
    fixskip = true,
    pagestyle = swut-main
  },
  section = {
    aftername = \hspace{3.89bp},
    format = \setstretch{1}\heiti\sffamily
      \fontsize{14bp}{21bp}\selectfont,
    % Keep consecutive text and section titles on the Word grid.
    beforeskip = 4.38bp,
    % Measured gap before the first line of text.
    aftertitle = \par\nobreak\vspace{1.84bp}\nobreak,
    afterskip = 0pt,
    afterindent = true
  },
  subsection = {
    aftername = \hspace{3.89bp},
    format = \setstretch{1}\heiti\sffamily
      \fontsize{12bp}{18bp}\selectfont,
    % Keep the title one normal body-line step away on both sides.
    beforeskip = 5.25bp,
    % The third level shares the paragraph baseline grid.
    aftertitle = \par\nobreak\vspace{.08bp}\nobreak,
    afterskip = 0pt,
    afterindent = true
  },
  paragraph = {
    format = \setstretch{1}\bfseries\songti
      \fontsize{12bp}{18bp}\selectfont,
    beforeskip = 0pt,
    afterskip = 0pt,
    afterindent = true,
    runin = false
  },
  contentsname = {目\hspace{2em}录},
  listfigurename = {图表清单},
  listtablename = {图表清单},
  figurename = {图},
  tablename = {表},
  appendixname = {附录}
}
% LaTeX suppresses a subsection's normal beforeskip when it immediately
% follows another heading. Restore the same body-line gap in that case only.
\pretocmd{\subsection}{%
  \if@nobreak\vspace{5.25bp}\fi
}{}{%
  \ClassWarning{swutthesis}{Unable to patch adjacent subsection spacing}%
}

% ----------------------------------------------------------------------------
% 8. Abstracts, keywords, contents and lists
% ----------------------------------------------------------------------------
% Standalone introduction starts the Arabic sequence but does not increment chapter.
% Word places chapter 1 one extra line below its usual chapter start.
\newcommand{\swutfirstchapter}[1]{%
  \ctexset{chapter/beforeskip=27.83bp,chapter/afterskip=15.30bp}
  \chapter{#1}%
  \ctexset{chapter/beforeskip=15.83bp,chapter/afterskip=15.12bp}}
\newcommand{\swutintroduction}{%
  {\ctexset{chapter/beforeskip=16.00bp,chapter/afterskip=15.10bp}\chapter*{引\hspace{2em}言}}%
  \phantomsection\addcontentsline{toc}{chapter}{引言}%
}
\newenvironment{cnabstract}{%
  \frontmatter
  \thispagestyle{swut-front}
  \begingroup
  \setstretch{1}
  \vspace*{.72bp}
  \noindent\makebox[\textwidth][c]{%
    \heiti\sffamily\fontsize{15bp}{22.5bp}\selectfont 摘\hspace{2em}要}\par
  \vspace{3.02bp}
  \songti\rmfamily\fontsize{12bp}{23.34bp}\selectfont
  \swut@bodyglue\setlength{\parindent}{24bp}
  \setlength{\parskip}{0pt}
  \indent\ignorespaces
}{\par\endgroup\clearpage}

% Warn about keyword counts without blocking compilation.
\ExplSyntaxOn
\NewDocumentCommand{\swutcheckcnkeywords}{m}
  {
    \seq_set_split:Nnn \l_tmpa_seq {；} {#1}
    \int_compare:nNnT {\seq_count:N \l_tmpa_seq} < {3}
      {
        \ClassWarning{swutthesis}
          {Chinese~keyword~count~is~\int_eval:n{\seq_count:N\l_tmpa_seq};
           expected~3--5}
      }
    \int_compare:nNnT {\seq_count:N \l_tmpa_seq} > {5}
      {
        \ClassWarning{swutthesis}
          {Chinese~keyword~count~is~\int_eval:n{\seq_count:N\l_tmpa_seq};
           expected~3--5}
      }
  }
\NewDocumentCommand{\swutcheckenkeywords}{m}
  {
    \seq_set_split:Nnn \l_tmpa_seq {;} {#1}
    \int_compare:nNnT {\seq_count:N \l_tmpa_seq} < {3}
      {
        \ClassWarning{swutthesis}
          {English~keyword~count~is~\int_eval:n{\seq_count:N\l_tmpa_seq};
           expected~3--5}
      }
    \int_compare:nNnT {\seq_count:N \l_tmpa_seq} > {5}
      {
        \ClassWarning{swutthesis}
          {English~keyword~count~is~\int_eval:n{\seq_count:N\l_tmpa_seq};
           expected~3--5}
      }
  }
\ExplSyntaxOff

\newcommand{\cnkeywords}[1]{%
  \swutcheckcnkeywords{#1}%
  \par\vspace{26.28bp}
  \noindent{\heiti\sffamily\fontsize{15bp}{22.5bp}\selectfont 关键词：}%
  {\songti\rmfamily\fontsize{12bp}{18bp}\selectfont #1}\par
}

\newenvironment{enabstract}{%
  \clearpage
  \thispagestyle{swut-front}
  \begingroup
  \setstretch{1}
  \vspace*{-.48bp}
  \noindent\makebox[\textwidth][c]{%
    \bfseries\rmfamily\fontsize{15bp}{22.5bp}\selectfont ABSTRACT\hspace{2.25bp}}\par
  \vspace{3.54bp}
  \normalfont\rmfamily\fontsize{12bp}{20.67bp}\selectfont
  \swut@bodyglue\setlength{\parindent}{24bp}
  \setlength{\parskip}{0pt}
  \indent\ignorespaces
}{\par\endgroup\clearpage}

\newcommand{\enkeywords}[1]{%
  \swutcheckenkeywords{#1}%
  \par\vspace{29.30bp}
  \noindent{\normalfont\rmfamily\fontsize{15bp}{22.5bp}\selectfont Keywords: }%
  {\normalfont\rmfamily\fontsize{12bp}{18bp}\selectfont #1}\par
}

% Table of contents typography and number/title alignment.
\renewcommand{\cfttoctitlefont}{%
  \hfill\heiti\sffamily\fontsize{15bp}{22.5bp}\selectfont}
\renewcommand{\cftaftertoctitle}{\hfill}
\setlength{\cftbeforetoctitleskip}{-8.23bp}
\setlength{\cftaftertoctitleskip}{3.05bp}
\renewcommand{\cftchapfont}{\songti\rmfamily\fontsize{12bp}{23.34bp}\selectfont}
\renewcommand{\cftchappagefont}{\rmfamily\fontsize{12bp}{23.34bp}\selectfont}
\renewcommand{\cftsecfont}{\songti\rmfamily\fontsize{12bp}{23.34bp}\selectfont}
\renewcommand{\cftsecpagefont}{\rmfamily\fontsize{12bp}{23.34bp}\selectfont}
\renewcommand{\cftsubsecfont}{\songti\rmfamily\fontsize{12bp}{23.34bp}\selectfont}
\renewcommand{\cftsubsecpagefont}{\rmfamily\fontsize{12bp}{23.34bp}\selectfont}
\newlength{\swut@tocnumbergap}
\setlength{\swut@tocnumbergap}{0bp}
% XeCJK supplies a 6 bp inter-script space after the normalized number box;
% keep the full 6 bp used in the Word contents.
\newcommand{\swut@tocnumberseparator}{\hspace{-\swut@tocnumbergap}}
\newcommand{\swut@tocchapternormalization}{\hspace{-.3em}}
\renewcommand{\cftchappresnum}{\heiti}
\renewcommand{\cftchapaftersnumb}{%
  \swut@tocchapternormalization\swut@tocnumberseparator}
\renewcommand{\cftsecaftersnumb}{\swut@tocnumberseparator}
\renewcommand{\cftsubsecaftersnumb}{\swut@tocnumberseparator}
\setlength{\cftbeforechapskip}{0pt}
\setlength{\cftbeforesecskip}{0pt}
\setlength{\cftbeforesubsecskip}{0pt}
\setlength{\cftchapindent}{21bp}
\setlength{\cftsecindent}{42bp}
\setlength{\cftsubsecindent}{63bp}
\setlength{\cftfigindent}{21bp}
\setlength{\cfttabindent}{21bp}
% Align the dots to Word's 3 bp tab grid starting at the paper edge.
\renewcommand{\cftdot}{\hbox{\kern-1.8bp.\kern1.8bp}}
\renewcommand{\cftdotsep}{0}
\renewcommand{\cftchapleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cftsecleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cftsubsecleader}{\cftdotfill{\cftdotsep}}
% Use one uninterrupted leader followed by a fixed gap and the page number.
% Drawing a second leader inside tocloft's fixed page-number box restarts the
% dot pattern and creates a visibly irregular gap before one-digit pages.
\newcommand{\swut@tocfillnum}[4]{%
  {#1}\nobreak\hspace{-.1em}\nobreak{#2#3}#4\par}
\renewcommand{\cftchapfillnum}[1]{%
  \swut@tocfillnum{\cftchapleader}{\cftchappagefont}{#1}%
    {\cftchapafterpnum}}
\renewcommand{\cftsecfillnum}[1]{%
  \swut@tocfillnum{\cftsecleader}{\cftsecpagefont}{#1}%
    {\cftsecafterpnum}}
\renewcommand{\cftsubsecfillnum}[1]{%
  \swut@tocfillnum{\cftsubsecleader}{\cftsubsecpagefont}{#1}%
    {\cftsubsecafterpnum}}
\renewcommand{\cftfigfillnum}[1]{%
  \swut@tocfillnum{\cftfigleader}{\cftfigpagefont}{#1}%
    {\cftfigafterpnum}}
\renewcommand{\cfttabfillnum}[1]{%
  \swut@tocfillnum{\cfttableader}{\cfttabpagefont}{#1}%
    {\cfttabafterpnum}}
\renewcommand{\cftfigpresnum}{图\hspace{6bp}}
\renewcommand{\cfttabpresnum}{表\hspace{6bp}}
% A single-digit chapter/item number such as "图 4.1" or "表 4.1" is followed
% by the same approximately 3 bp gap used by numbered headings.
\setlength{\cftfignumwidth}{36bp}
\setlength{\cfttabnumwidth}{36bp}

\newcommand{\swuttableofcontents}{%
  \clearpage
  % Continue the Roman sequence established by the Chinese abstract.
  \pagestyle{swut-front}
  \swut@setfrontplain
  {\setstretch{1}\songti\rmfamily\fontsize{12bp}{23.34bp}\selectfont
    % Normalize each number box to the actual number width.  CTeX's chapter
    % label carries an extra .3 em space, cancelled separately by
    % \swut@tocchapternormalization; the actual separator is shared.
    \settowidth{\cftchapnumwidth}{第一章}%
    \settowidth{\cftsecnumwidth}{1.1}%
    \settowidth{\cftsubsecnumwidth}{1.1.1}%
    \tableofcontents}
}

\newcommand{\listoffiguresandtables}{%
  \clearpage
  {\ctexset{chapter/beforeskip=2.50bp}\chapter*{图表清单}}
  \thispagestyle{swut-front}\vspace{.18bp}
  % ctexbook writes an \addvspace entry for every chapter, including chapters
  % without a figure/table.  Ignoring those structural entries prevents empty
  % chapters from accumulating into conspicuous blank strips in the combined
  % list.  Keep one explicit baseline between the figure and table groups.
  \begingroup
  \let\addvspace\@gobble
  \@starttoc{lof}
  \endgroup
  \vspace{\baselineskip}
  \begingroup
  \let\addvspace\@gobble
  \@starttoc{lot}
  \endgroup
}

% ----------------------------------------------------------------------------
% 9. Figures, tables, equations, footnotes and code
% ----------------------------------------------------------------------------
\DeclareCaptionFont{swutcaption}{\heiti\sffamily\zihao{5}}
\captionsetup{
  font=swutcaption,
  labelsep=space,
  justification=centering,
  singlelinecheck=true
}
\captionsetup[figure]{position=bottom,skip=6pt}
\captionsetup[table]{position=top,skip=0pt}
\captionsetup[longtable]{position=top,skip=0pt}
% LaTeX vertically centres floats on a float-only page by default.  Start such
% pages at the top of the text area so a deferred full-page figure does not
% appear suspended in the middle of an otherwise empty page.
\setlength{\@fptop}{0pt}
% Permit a large top float to share its destination page with even a short
% following paragraph.  These thresholds work with the recommended 0.62
% text-height image cap while avoiding a needless float-only page.
\renewcommand{\topfraction}{0.90}
\renewcommand{\bottomfraction}{0.70}
\renewcommand{\textfraction}{0.05}
\renewcommand{\floatpagefraction}{0.75}
\setlength{\heavyrulewidth}{1.5bp}
\setlength{\lightrulewidth}{0.75bp}
\setlength{\cmidrulewidth}{0.75bp}
\renewcommand{\arraystretch}{1.2}
% Set the line stretch before selecting the physical size; changing it
% afterwards can restore the 12 bp body size in the current CTeX release.
\newcommand{\swut@five}{\setstretch{1}\fontsize{10.5bp}{12.6bp}\selectfont}
\newenvironment{swuttable}{\par\swut@five}{}
% Full-width three-line table. The stretchable inter-column space keeps the
% first and last rules aligned with the text block instead of the cell content.
\newenvironment{swuttabular}[1]{%
  \begin{tabular*}{\textwidth}{@{\extracolsep{\fill}}#1@{}}%
}{%
  \end{tabular*}%
}
\newenvironment{swutlongtable}[1]{%
  \par
  \begingroup
  \swut@five
  \begin{longtable}{#1}%
}{%
  \end{longtable}
  \endgroup
}
% Use in the repeated longtable head. The unnumbered caption prevents a
% duplicate list-of-tables entry while retaining the original table number.
\newcommand{\swutcontinuedcaption}[1]{\caption*{\tablename~\thetable（续）\enspace #1}\\}

% Keep source order around large objects.  The relaxed float thresholds above
% allow a deferred figure or table to share the next page with the following
% body text instead of forcing that text onto a third page.
\AfterEndEnvironment{figure}{\FloatBarrier}
\AfterEndEnvironment{table}{\FloatBarrier}

\numberwithin{equation}{chapter}
% Do not let the book chapter reset count as a phantom first footnote.
\counterwithout*{footnote}{chapter}
\MakePerPage{footnote}
\interfootnotelinepenalty=10000
\renewcommand{\thefootnote}{\arabic{footnote}}
\renewcommand{\footnotesize}{\def\baselinestretch{1}\fontsize{9bp}{10.8bp}\selectfont}

\lstset{
  basicstyle=\swut@five\ttfamily,
  commentstyle=\upshape,
  upquote=true,
  backgroundcolor=\color{black!5},
  frame=none,
  numbers=none,
  breaklines=true,
  columns=fullflexible,
  keepspaces=true,
  showstringspaces=false,
  tabsize=4,
  xleftmargin=0.5em,
  xrightmargin=0.5em,
  % Listings stay in the text flow and may break naturally across pages.
  % Keeping them non-floating avoids half-page code panels being centred on
  % otherwise empty float pages.
  % Leave a visible gap between shaded code and the preceding paragraph.
  aboveskip=0.3\baselineskip,
  belowskip=0.5\baselineskip
}

% ----------------------------------------------------------------------------
% 10. Bibliography and acknowledgements
% ----------------------------------------------------------------------------
\newif\ifswutbibintoc
\swutbibintoctrue
\defbibheading{bibliography}[\bibname]{%
  {\ctexset{chapter/beforeskip=28.12bp}\chapter*{#1}}
  \thispagestyle{swut-main}
  \phantomsection
  \ifswutbibintoc\addcontentsline{toc}{chapter}{#1}\fi
}
\AtBeginBibliography{%
  \swut@five
  \setlength{\rightskip}{0pt plus 4em}%
  \setcounter{biburlucpenalty}{9000}%
  \setcounter{biburllcpenalty}{9000}%
  \setcounter{biburlnumpenalty}{9000}%
}
\setlength{\bibitemsep}{0pt}

\newenvironment{acknowledgements}{%
  \clearpage
  \begingroup
  \ctexset{chapter/beforeskip=15.99bp,chapter/afterskip=14.87bp}\chapter*{致\hspace{2em}谢}
  \thispagestyle{swut-main}
  \phantomsection
  \addcontentsline{toc}{chapter}{致谢}
  \setstretch{1}%
  \songti\rmfamily\fontsize{12bp}{23.34bp}\selectfont
  \swut@bodyglue\setlength{\parindent}{24bp}%
  \setlength{\parskip}{0pt}%
  \indent\ignorespaces
}{\par\endgroup}

% ----------------------------------------------------------------------------
% 11. PDF metadata
% ----------------------------------------------------------------------------
\AtBeginDocument{%
  \hypersetup{
    pdftitle={\ifswutguide 2027届软件工程毕业设计报告模板与写作指南\else\swut@title\fi},
    pdfauthor={\swut@author},
    pdfsubject={山东外国语职业技术大学2027届软件工程毕业设计报告}
  }
}

\endinput
