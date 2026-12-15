# Pipeline + Walk Test — for repeated production

For work you do **again and again** (videos, product listings, social posts), a one-off brief isn't enough. Give the production a structure.

## A) Sequence
Each production is a folder with **numbered steps**. The rule: **one step's output is the next step's input.** The agent reads the order from the numbers → you never re-explain "where we are"; it looks at the folder and continues from the first empty number.

```
production/<item>/
  01-topic.md        # what + why
  02-script.md       # built from 01
  03-assets/         # built from 02
  04-config.json     # assembled from 02 + 03
  05-output          # produced from 04
  06-publish.md      # title, description, checklist (from 01 + 05)
```

## B) Walk Test
Before you ship, **walk the sequence from 01 to the end.** For each step: does its input fully arrive from the previous step? Any gap?
**If you can walk to the end without getting stuck, it's ready.** The first number you get stuck on = the missing work.

### Generic walk checklist
1. Is the first step (topic/source/idea) filled in?
2. Does each next step fully use the previous step's output? (missing input → stop)
3. Does the production step run without error?
4. Does the last step (publish) contain every field? (title, description, checklist)
5. No stuck number → **ready.**

> Only for repeated/structured work. For a one-off, this is overhead — skip it.
