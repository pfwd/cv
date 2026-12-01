---
name: tailor-cv
description: Compare the CV with a specific job ad, show which requirements and keywords are covered, weak or missing, and write a tailored copy of the CV (headline, summary, skills order and emphasis) to output/tailored/ without changing index.md. Use when Peter pastes a job description or link, or asks to tailor or target the CV for a role.
---

# tailor-cv

The tailored CV is a private copy for one application. `index.md` stays the master and is never changed by this skill.

## Step 1: Get the job ad

- Use the text Peter pasted. If he gave a URL, fetch it. If the fetch fails, ask him to paste the ad.
- Pick a short slug from the company and role, e.g. `acme-symfony-contractor`.

## Step 2: Analyse

Read `CLAUDE.md` and `index.md`, then pull from the ad:

- **Must-haves** and **nice-to-haves**, as the ad itself ranks them.
- **Keywords** an applicant-tracking system would match: technologies, methods, sector terms (e.g. "fintech", "multi-tenant", "PHP 8.3", "DDD").
- **Contract terms:** IR35, day rate, location, remote or on-site, start date. Compare these with the CV header (available January 2027, Outside IR35, Gloucester, remote) and flag any clash.

Show Peter a table before writing anything:

| Requirement | Evidence on CV | Status |
|---|---|---|
| Symfony 6+ | Flying Colours, Peter Fisher Coaching (Symfony 8) | Strong |
| Kubernetes | Core Skills only, no role shows it | Weak |
| Go | — | Missing |

- **Strong:** a role or project shows it.
- **Weak:** it's only in Core Skills, or it's old.
- **Missing:** not on the CV.

For each **Missing** item, ask whether Peter has real experience to add. **Never add a skill or claim he hasn't confirmed.**

## Step 3: Write the tailored copy

Copy `index.md` to `output/tailored/<slug>.md` (create the folder). Only change the copy:

- **Headline:** lead with what the ad asks for most, using its own words where true.
- **Summary:** rewrite to two or three sentences aimed at this role.
- **Core Skills:** move the lines that matter most for this role to the top, and the ad's keywords to the front of each line. Don't remove legacy technologies unless the CV needs to get shorter.
- **Role bullets:** reword so the most relevant work comes first in each bullet, using the ad's terms where they're accurate. Don't invent results.
- Keep house style (`CLAUDE.md`) and at most 3 pages.

## Step 4: Build and report

```bash
nix-shell --run 'make build-pdf build-docx SRC=output/tailored/<slug>.md NAME=tailored/<slug>'
```

Check the page count, and render and look at page 1. Then report:

- the coverage table, updated with anything Peter confirmed
- a short list of what changed, compared with `index.md`
- the paths of the tailored `.md`, `.pdf` and `.docx` files
- any contract-terms clash, and points worth covering in a cover note

`output/` is gitignored, so tailored CVs are never committed and never published to GitHub Pages. If a change would improve the master CV for every application, suggest it separately. Don't apply it to `index.md` here.
