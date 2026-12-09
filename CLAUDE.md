# CLAUDE.md

Peter Fisher's CV, written in Markdown and built with pandoc into PDF, DOCX, TXT and HTML.

## Files

- `index.md` is the **only source**. Edit this file.
- `README.md` must be an **exact copy** of `index.md`: GitHub shows the README, GitHub Pages serves `index.md`. `make sync` (run by `make build`) copies it.
- `output/` holds the built files and is gitignored. Tailored CVs go in `output/tailored/` so they are never committed.
- This repo is **public**, and `master` is published at https://pfwd.github.io/cv/. Anything merged to `master` is public.

## Building

```bash
./run.sh make build
```

`run.sh` runs the command inside `nix-shell` when Nix is installed, otherwise with natively installed tools (Homebrew on macOS, see `INSTALL.md`), and says what is missing. Prefix any build or check command with it, e.g. `./run.sh pdfinfo output/peter_fisher_cv.pdf`. `shell.nix` provides pandoc, TeX Live (LuaLaTeX), the Noto Color Emoji font, poppler-utils and curl. The PDF uses LuaLaTeX because XeLaTeX cannot render colour emoji. A clean build prints no `Missing character` warnings.

Fonts: the PDF is set in **Liberation Sans** (metric-compatible with Arial), left-aligned rather than justified. The Makefile stops LaTeX splitting a role or project across pages and keeps role headings tight to their bullets; if a change pushes the PDF to 4 pages, trim content rather than loosening that rule. The DOCX uses `reference.docx`, pandoc's default Word template with its theme fonts changed to **Arial**.

## House style

- **No emoji** anywhere in the CV.
- **UK spelling** (specialise, optimise, catalogue).
- **No Oxford comma** in simple lists ("Symfony, API Platform and React"). Keep it only where a long list would otherwise be misread.
- **Role headings:** `### **YYYY–YYYY – Job Title @ Agency / Client**`, with en dashes (–), not hyphens. Use one year when the role sat within a single year. Use `Present` for things still going.
- **Client names:** `Agency / Client`, e.g. `BJSS / Specsavers`.
- **Job titles:** "Full Stack" (two words, no hyphen) and "Developer" in full, never "Dev". In running prose, "full-stack" is hyphenated as an adjective.
- **Bullets** start with a past-tense verb where possible (Built, Migrated, Upgraded) and name the stack in the same line. One or two bullets per role.
- **Earlier Experience** (pre-2016) roles get one bullet each.
- **Core Skills** must list every technology claimed in a role or project, and the Symfony version range must match the newest version used.
- **Experience** is "20+ years", matching the first role in 2007.
- **Length:** at most 3 PDF pages.

## Claims

Every claim must be true and checkable. Never invent metrics, team sizes, dates or venues. When a number would strengthen a bullet but isn't known, ask Peter for it rather than guessing. Old legacy technologies are a selling point and stay in the CV.

## Workflow

Work on a branch and open a PR. Never commit directly to `master`.

## Skills

- `/build-cv` builds and checks every output.
- `/review-cv` reviews the CV and recommends improvements without editing.
- `/add-role` adds a contract role or personal project.
- `/tailor-cv` compares the CV with a job ad and writes a tailored copy to `output/tailored/`.
