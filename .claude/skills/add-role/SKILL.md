---
name: add-role
description: Add a new contract role or personal project to the CV in the house format, gather the details that make a strong entry, update Core Skills to match, then build and check. Use when Peter mentions a new contract, client, job, or side project to put on the CV, or asks to update a role.
---

# add-role

## Step 1: Gather the facts

Use what Peter has already said. Ask, in a single message, only for what's still missing:

- **Contract or personal project?** Contracts go at the top of `## Selected Contract Experience`. Projects go in `## Personal Projects`, newest first.
- **Dates:** years only. Use `Present` if it's ongoing.
- **Job title:** the title on the contract. If Peter wants a different title, point out once that references will give the contract title.
- **Agency and client:** written `Agency / Client`. Check which is which.
- **Stack:** frameworks, languages and tools.
- **What he did and what changed as a result.** Ask for at least one result: users, team size, time saved, size of an upgrade, money, incidents prevented. If there isn't one, write the entry without it. **Never make up a number.**

For a personal project with a local or GitHub repo, offer to read it and draw the details from the README, docs and commit history. Only claim what the repo shows.

## Step 2: Write the entry

Follow `CLAUDE.md`:

```markdown
### **2026 – Full Stack Developer @ Agency / Client**
- Built <what> with <stack>, <result>.
- <Second bullet only if it adds something different, e.g. the AI or team-process angle.>
```

- One or two bullets. Start each with a past-tense verb ("Building" for something still going).
- UK spelling, no Oxford comma, no emoji.
- If the new role makes another stop being current, update that one: its end year, its tense, and any "Present".

## Step 3: Keep the rest of the CV consistent

- **Core Skills:** add every new technology to the right line. Bump version ranges (e.g. `Symfony (2–8)`). Don't list anything twice.
- **Headline and summary:** if the new role changes the main story (for example, a first AI role), suggest an update and ask before making it.
- **Length:** if the PDF grows past 3 pages, suggest what to trim (merge the oldest bullets, shorten Earlier Experience) and ask before cutting.

## Step 4: Build and commit

- Run the `build-cv` skill. It syncs `README.md`, builds and checks everything.
- Work on a branch, not `master`. Commit `index.md` and `README.md` together, with a message naming the role.
- Show Peter the new entry as it reads in the CV, plus anything else that changed. Ask before pushing or opening a PR.
