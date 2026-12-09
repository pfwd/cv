---
name: build-cv
description: Build every CV output (PDF, DOCX, TXT, HTML) from index.md and check the result - README.md in sync, no build warnings, page count, PDF metadata, working links, and a visual check of the rendered PDF. Use after any change to index.md or the Makefile, or when asked to build, rebuild, regenerate or check the CV.
---

# build-cv

Builds the CV and proves the output is right. Report problems; don't silently fix the CV here.

## Step 1: Build

```bash
./run.sh make build 2>&1 | grep -vE '^(copying|building|created|structuredAttrs|texlive)'
```

`make build` copies `index.md` to `README.md`, empties `output/`, then builds all four formats.

- Any `Missing character` warning means a character the fonts can't draw slipped into the CV (often an emoji, which house style bans). Find it with `grep -nP '[\x{1F300}-\x{1FAFF}\x{2600}-\x{27BF}\x{FE0F}]' index.md`.
- If pandoc or LaTeX fails, show the error and stop.

## Step 2: Check the files

Run each with `./run.sh` in front, e.g. `./run.sh pdfinfo output/peter_fisher_cv.pdf`:

- `cmp index.md README.md`: they must be identical.
- `ls -la output/`: all four `peter_fisher_cv.*` files exist and aren't empty.
- `pdfinfo output/peter_fisher_cv.pdf`: report **Pages** (house limit: 3), and check **Title** is `Peter Fisher – CV` and **Author** is `Peter Fisher`.

## Step 3: Check every link

Extract every URL from `index.md` and request each one:

```bash
grep -oE '\]\((https?://[^)]+)\)' index.md | sed -E 's/^\]\(|\)$//g' | sort -u | while read -r u; do
  printf '%s %s\n' "$(curl -sL -A 'Mozilla/5.0' -o /dev/null -w '%{http_code}' --max-time 15 "$u")" "$u"
done
```

- 200 is fine.
- **packtpub.com and linkedin.com block automated requests** (403/999). Report these as "could not verify", not as broken.
- Anything else that isn't 2xx/3xx is broken. Report it.
- Skip `mailto:` links.

## Step 4: Look at the PDF

Render every page and view each image with the Read tool. Use the scratchpad directory if the session has one.

```bash
./run.sh pdftoppm -r 70 -png output/peter_fisher_cv.pdf <scratchpad>/page
```

Check for:
- lines wrapping badly, especially the header contact lines
- a heading stranded at the bottom of a page
- missing characters
- a last page with only a line or two on it

## Step 5: Report

Give a short summary:
- the build result
- the page count
- metadata OK or not
- each link problem
- any layout issues seen

`output/` is gitignored, so there is nothing to commit from a build. `README.md` may have changed; say so if it did.
