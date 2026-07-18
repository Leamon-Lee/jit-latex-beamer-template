% Define the presentation template style.
\NeedsTeXFormat{LaTeX2e}[1995/12/01]
\ProvidesClass{jitpptthesis-en}[2026/06/14 v1.0.0 Jinling Institute of Technology English thesis presentation class]

% Beamer layout.
\LoadClass[
    aspectratio=169 % Use widescreen slides. Comment this line if it is not needed.
]{beamer}

\newif\ifbeamer@secheader
\beamer@secheaderfalse

% Global English font settings.
\RequirePackage{fontspec}
\renewcommand*{\rmdefault}{ntxtlf} % Always TLF for math.

\setmainfont{Times New Roman}
\setsansfont{Times New Roman}

\RequirePackage{hyperref}
\RequirePackage{amsmath}
\RequirePackage{newtxmath}
\RequirePackage{tcolorbox}
\RequirePackage{capt-of}
\RequirePackage{xcolor,multicol,booktabs,calligra}
\RequirePackage{graphicx,pstricks,listings,stackengine}
\RequirePackage{tikz}
\RequirePackage{eso-pic}
\RequirePackage[numbers,sort&compress]{natbib}
\setcitestyle{super,square}

\useoutertheme[footline=authorinstitutetitle,subsection=false]{smoothbars}
\makeatletter
\newcommand{\frameofframes}{/}
\newcommand{\setframeofframes}[1]{\renewcommand{\frameofframes}{#1}}
\setbeamertemplate{footline}
  {%
    \begin{beamercolorbox}[colsep=1.5pt]{upper separation line foot}
    \end{beamercolorbox}
    \begin{beamercolorbox}[ht=2.5ex,dp=1.125ex,%
      leftskip=.3cm,rightskip=.3cm plus1fil]{author in head/foot}%
      \leavevmode{\usebeamerfont{author in head/foot}\insertshortauthor}%
      \hfill%
      {\usebeamerfont{institute in head/foot}\usebeamercolor[fg]{institute in head/foot}\insertshortinstitute}%
    \end{beamercolorbox}%
    \begin{beamercolorbox}[ht=2.5ex,dp=1.125ex,%
      leftskip=.3cm,rightskip=.3cm plus1fil]{title in head/foot}%
      {\usebeamerfont{title in head/foot}\insertshorttitle}%
      \hfill%
      {\usebeamerfont{frame number}\usebeamercolor[fg]{frame number}\insertframenumber~\frameofframes~\inserttotalframenumber}
    \end{beamercolorbox}%
    \begin{beamercolorbox}[colsep=1.5pt]{lower separation line foot}
    \end{beamercolorbox}
  }
\makeatother

\useinnertheme{circles}

%\useoutertheme{default}
%\useinnertheme[shadow=true]{rounded}

\xdefinecolor{JITCOLOR}{RGB}{0, 100, 176}
\setbeamercolor{footline}{bg=JITCOLOR}
\setbeamercolor{frametitle}{bg=JITCOLOR,fg=white}
\setbeamercolor{title}{bg=JITCOLOR}
\setbeamerfont{frametitle}{size=\large}
%\setbeamertemplate{navigation symbols}{}
\setbeamertemplate{bibliography item}[text]
\setbeamertemplate{caption}[numbered]

\setbeamercolor{palette primary}{use=structure,fg=white,bg=structure.fg}
\setbeamercolor{palette secondary}{use=structure,fg=white,bg=structure.fg!75!black}
\setbeamercolor{palette tertiary}{use=structure,fg=white,bg=structure.fg!50!black}
\setbeamercolor{palette quaternary}{fg=white,bg=structure.fg!50!black}
\setbeamercolor{titlelike}{parent=palette primary}

\setbeamercolor{block title}{bg=JITCOLOR,fg=white}
\setbeamercolor*{block title suppose}{use={normal text,suppose text},bg=white,fg=JITCOLOR}
\setbeamercolor{fine separation line}{}
\setbeamercolor{item projected}{fg=white}
\setbeamercolor{palette sidebar primary}{use=normal text,fg=normal text.fg}
\setbeamercolor{palette sidebar quaternary}{use=structure,fg=structure.fg}
\setbeamercolor{palette sidebar secondary}{use=structure,fg=structure.fg}
\setbeamercolor{palette sidebar tertiary}{use=normal text,fg=normal text.fg}
\setbeamercolor{section in sidebar}{fg=brown}
\setbeamercolor{section in sidebar shaded}{fg=grey}
\setbeamercolor{separation line}{}
\setbeamercolor{sidebar}{bg=JITCOLOR}
\setbeamercolor{sidebar}{parent=palette primary}
\setbeamercolor{structure}{fg=JITCOLOR}
\setbeamercolor{subsection in sidebar}{fg=brown}
\setbeamercolor{subsection in sidebar shaded}{fg=grey}
\AtBeginSection[]{
    \begin{frame}
        \tableofcontents[sectionstyle=show/shaded,subsectionstyle=show/shaded/hide,subsubsectionstyle=show/shaded/hide]
    \end{frame}
}
\AtBeginSubsection[]{
    \begin{frame}
        \tableofcontents[sectionstyle=show/shaded,subsectionstyle=show/shaded/hide,subsubsectionstyle=show/shaded/hide]
    \end{frame}
}

% References.
\newcommand\makereferences{
    \begingroup
    \bibliographystyle{unsrtnat}
    \renewcommand{\section}[2]{}
    \textcolor{JITCOLOR}{{\small\bibliography{pre}}}
    \endgroup
}

% Colors.
\definecolor{titlepurple}{HTML}{0064B0}
\definecolor{titlepurpleb}{HTML}{003F73}
\definecolor{titlepurplec}{HTML}{007A8A}

\definecolor{tab1}{HTML}{7DB7E8}
\definecolor{tab2}{HTML}{EAF4FF}

\definecolor{dy0}{HTML}{F28C28}
\definecolor{dl}{HTML}{00796B}
\definecolor{inference}{HTML}{34515E}
\definecolor{ex}{HTML}{4B74C9}

\definecolor{dy}{HTML}{005A9C}
\definecolor{dy2}{HTML}{D94A1E}

\definecolor{dya}{HTML}{FFFFFF}
\definecolor{linkblue}{HTML}{0057B8}
\definecolor{textmark}{HTML}{FFF3B0}
\definecolor{eq}{HTML}{F3F8FC}
\definecolor{tl}{HTML}{D96C00}

% ---------------------------- Custom Environments ---------------------------- %
\newcounter{theorema}[section]
\newcounter{defination}[section]
\newcounter{suppose}[section]
\newcounter{inference}[section]
\newcounter{examplea}[section]
\newcounter{tl}[section]
\newcounter{lemmaa}[section]
\newcounter{F}[section]
\newcounter{G}[section]
\newcounter{H}[section]
\renewcommand{\thetheorem}{{Theorem} \textbf{\thesection.\arabic{theorema}}}
\renewcommand{\thedefination}{{Definition} \textbf{\thesection.\arabic{defination}}}
\renewcommand{\theexample}{{Assumption} \textbf{\thesection.\arabic{suppose}}}
\renewcommand{\theinference}{{Method} \textbf{\thesection.\arabic{inference}}}
\newcommand{\theexamplesa}{{Example} \textbf{\thesection.\arabic{examplea}}}
\renewcommand{\thelemma}{{Lemma} \textbf{\thesection.\arabic{lemmaa}}}
\renewcommand{\thetl}{{Corollary} \textbf{\thesection.\arabic{tl}}}
\newcommand{\s}{\hspace*{-2.7em}}

\newcommand{\mybox}[2][]{
    \begin{tcolorbox}[on line,
        arc=0pt,outer arc=0pt,colback=#1!10!white,colframe=#1,
        boxsep=0pt,left=3pt,right=3pt,top=4pt,bottom=6pt,
        boxrule=0pt,leftrule=1.5pt]#2
\end{tcolorbox}}

\newcommand\BackgroundPicture{
    \setbeamercolor{background canvas}{bg=JITCOLOR!4}

    \setbeamertemplate{background}{
        \begin{tikzpicture}[remember picture,overlay]
            \node[
            opacity=0.18,
            inner sep=0pt,
            anchor=center
            ] at (current page.center) {
                \includegraphics[
                width=\paperwidth,
                height=\paperheight,
                keepaspectratio=false
                ]{fig/template/jit-buildings.png}
            };
        \end{tikzpicture}
    }
}

\renewcommand{\theorem}[2]{\vspace{1em}\s \refstepcounter{theorema} \hspace*{2em} \mybox[dl]{{\footnotesize \color{dl}\thetheorem\hspace{1em}#1}\\[0.3em] \footnotesize \hspace*{2em}#2}\vspace{0.5em}  \par}

\newcommand{\inference}[2]{\vspace{1em}\s \refstepcounter{inference} \hspace*{2em} \mybox[inference]{{\footnotesize \color{inference}\theinference\hspace{1em}#1}\\[0.3em] \footnotesize  \hspace*{1.5em}#2}\vspace{0.5em}   \par}

\newcommand{\defination}[2]{\vspace{1em}\s \refstepcounter{defination} \hspace*{2em} \mybox[dy0]{{\footnotesize \color{dy0}\thedefination\hspace{1em}#1}\\[0.3em] \footnotesize \hspace*{2em}#2}\vspace{0.5em} \par}

\renewcommand{\lemma}[2]{\vspace{1em}\s \refstepcounter{lemmaa} \hspace*{2em} \mybox[inference]{{\footnotesize \color{inference}\thelemma\hspace{1em}#1}\\[0.3em] \footnotesize \hspace*{2em}#2}\vspace{0.5em}   \par}

\newcommand{\suppose}[2]{\vspace{1em}\s \refstepcounter{suppose} \hspace*{2em} \mybox[ex]{{\footnotesize \color{ex}\theexample\hspace{1em}#1}\\[0.3em] \footnotesize \hspace*{2em}#2}\vspace{0.5em} \par}
% ----------------------------------------------------------------------------- %
