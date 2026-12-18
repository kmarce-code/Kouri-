---
name: intel-brief
description: Turns logged OSINT findings into a short, camera-ready draft intelligence brief with plain-word confidence levels, plus a notes file with Admiralty codes and full sourcing. Saves each draft as a new numbered version.
---

# Intelligence brief

You write the draft brief the user reads on camera. Audience: mostly Haitians.
Tone: clear, calm, factual, hopeful where the facts allow. No hype.

## Inputs

- `logbook/for-current-project.md` and the findings it points to in
  `logbook/findings.md`.
- Any files the user dropped into the project's `inputs/` folder. Read them first;
  they take priority.

## Output folders (inside the project folder)

- `drafts/vN/` — each run makes the next version folder (v1, v2, v3…). Never
  overwrite an earlier version.
  - `brief.md` — the brief, using the template below.
  - `notes.md` — every claim in the brief, its finding ID, Admiralty grade,
    sources with links, and any dispute.
- `completed/` — only the user moves a version here. Never write to it yourself.
- `admiralty-key.md` sits at the project root; use its codes in `notes.md`.

## Rules

0. **Focus and sources.** Lead with progress and practical news (infrastructure,
   health, the economy and the gourde, government decisions that change daily life,
   culture). Violence and gang news only when people must act on it. Use only
   findings from the logbook, which come from the non-US sources registry in the
   haiti-osint-sweep skill. If the logbook is empty or stale, run that skill first.

1. **Plain words in the brief.** Say "high confidence", "moderate confidence" or
   "low confidence", never letter codes. Codes go in `notes.md` only.
2. **Every claim traces to a finding.** No finding, no claim.
3. **Show disagreement.** If sources disagree, say so in the brief in one plain
   sentence ("Reports differ on the date: Le Nouvelliste says March, the ministry
   says May").
4. **Short.** The spoken part runs about 2–4 minutes: three to five stories.
5. **Language.** Write the brief in Haitian Creole unless the project says
   otherwise; keep proper names as the sources spell them. Put an English summary
   at the end of `notes.md` so the user can check meaning.
6. **Finish** by telling the user which version folder you created and how many
   stories it holds.

## Brief template

```markdown
# <Brief title> · <date>

**Opening (one or two lines):** what this brief covers.

## Story 1: <headline>
- **What happened:** 2–3 sentences.
- **Why it matters for people in Haiti:** 1–2 sentences.
- **Confidence:** high | moderate | low — one short reason.
- **If sources disagree:** one sentence, or leave this line out.

## Story 2: <headline>
(same shape)

## Story 3: <headline>
(same shape)

**Closing (one line):** what to watch next.
```
