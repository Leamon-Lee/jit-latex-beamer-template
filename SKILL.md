# JIT LaTeX Beamer Template Skill

## When To Use

Use this skill when creating or modifying presentation slides that should follow the Jinling Institute of Technology LaTeX Beamer style in this repository. It is suitable for course reports, thesis defenses, research talks, lab presentations, and academic seminars.

## Template Choice

- Use `pre-cn.tex` with `\documentclass{jitpptthesis-cn}` for Chinese slides.
- Use `pre-en.tex` with `\documentclass{jitpptthesis-en}` for English slides.
- Keep the class files `jitpptthesis-cn.cls` and `jitpptthesis-en.cls` in the repository root.
- Keep shared bibliography data in `pre.bib` unless a project-specific bibliography is required.

## Visual Style

- Preserve the JIT primary color `JITCOLOR = RGB(0, 100, 176)`.
- Use the supplied logo at `fig/template/jit-logo.png` and the campus background at `fig/template/jit-buildings.png`.
- Keep the default 16:9 aspect ratio.
- Prefer a clean academic layout: short frame titles, limited text density, clear equations, and figures with concise captions.
- Use the built-in accent colors for academic blocks instead of adding unrelated color systems.
- Do not mix multiple competing brand palettes in one deck.

## Slide Structure

Start from the corresponding demo file and keep this basic structure:

1. Metadata: `\title`, `\subtitle`, `\author`, `\institute`, and `\date`.
2. Title page.
3. Outline page with `\tableofcontents`.
4. Content sections with focused frames.
5. References with `\makereferences`.
6. Closing frame.

For a typical academic deck, include sections such as background, method, experiment or case study, results, conclusion, and future work.

## Reusable Blocks

Use the template-provided block commands for mathematical and academic statements:

```tex
\defination{Title}{Content}
\theorem{Title}{Content}
\suppose{Title}{Content}
\lemma{Title}{Content}
\inference{Title}{Content}
```

The command name `\defination` is intentionally kept for compatibility with the existing class files.

## Asset Organization

- Place reusable template assets under `fig/template/`.
- Place project-specific figures under a new subdirectory of `fig/`, for example `fig/results/`.
- Use relative paths so the deck works on GitHub, Overleaf, and local TeX Live.
- Keep exported preview images in `demo/`.

## Build Workflow

Use XeLaTeX and BibTeX:

```bash
make
make cn
make en
```

Manual Chinese build:

```bash
xelatex pre-cn
bibtex pre-cn
xelatex pre-cn
xelatex pre-cn
```

Manual English build:

```bash
xelatex pre-en
bibtex pre-en
xelatex pre-en
xelatex pre-en
```

Before committing, remove LaTeX process files such as `.aux`, `.log`, `.nav`, `.out`, `.snm`, `.synctex.gz`, `.toc`, `.bbl`, and `.blg`. The repository `.gitignore` already excludes these files.

## Editing Guidance For Agents

- Preserve existing class-file APIs unless the user explicitly asks for a style redesign.
- Prefer editing the demo `.tex` files for content changes and the `.cls` files only for reusable style changes.
- Keep README screenshots current when title-page styling changes.
- When adding new examples, include both Chinese and English equivalents when practical.
- Keep wording bilingual in public-facing documentation.

