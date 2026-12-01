---
name: review-cv
description: Review the CV (index.md) as a recruiter and as an editor, then report ranked recommendations without editing anything. Checks dates and numbers agree, claims are evidenced, house style from CLAUDE.md is followed, Core Skills covers every technology used, ATS keywords, length and layout. Use when asked to review the CV, check it, or suggest improvements.
---

# review-cv

A read-only review. Recommend; don't edit. Peter decides what to change.

## Step 1: Read

- Read `CLAUDE.md` (house style and rules on claims) and all of `index.md`, with line numbers.
- Build the PDF (`nix-shell --run 'make build'`), then render the pages and look at them, as in the `build-cv` skill. Some problems only show in the layout.
- Note recommendations Peter has already turned down (from the conversation or memory) so you don't repeat them.

## Step 2: Check

Work through every item below. Report only real findings, each tied to a line number.

**Facts that must agree**
- The years-of-experience figure in the headline and summary matches the first role (2007).
- Role dates run in reverse order, with no unexplained gaps or impossible overlaps.
- Anything marked `Present` really is ongoing. Ask if unsure.
- The same thing isn't described in two places with different dates or wording.

**Claims**
- Each claim is specific and checkable. Flag vague bullets ("maintained and improved…") and say what kind of number or outcome would strengthen them. **Never suggest a specific invented number.**
- Words like "led", "architected" and "introduced" need to be true. Flag any that sound bigger than the bullet supports.

**House style** (from `CLAUDE.md`)
- Heading format, `Agency / Client`, "Full Stack" / "Developer", en dashes, UK spelling, no emoji, Oxford commas, past-tense bullets.

**Skills coverage**
- Every technology named in a role or project appears in Core Skills. Applicant-tracking systems match on the skills section.
- Version ranges are current (for example, the Symfony range includes the newest version used).
- Nothing is listed twice across Core Skills lines.

**Recruiter view**
- The top third of page 1 says who Peter is, what he's best at, availability, IR35, location and contact details.
- The most recent and most relevant work is the easiest to find.
- Length is at most 3 pages, and the last page isn't nearly empty.

**Links**
- Run the link check from the `build-cv` skill. Linked public repos and profiles shouldn't contradict the CV.

## Step 3: Report

Rank the findings in three groups:

1. **Worth doing:** the biggest effect on getting interviews.
2. **Easy fixes:** quick consistency and wording fixes.
3. **Minor polish.**

For each finding, give the line number, what's wrong, and the suggested fix, with replacement wording where it helps. End by saying which ones you could make straight away and which need information from Peter. Don't edit `index.md` until he picks.
