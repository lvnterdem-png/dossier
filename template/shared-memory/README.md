# Shared memory (the bridge)

The one folder every AI tool reads and writes, so they all continue with the same context.

- `rules.md` — rules that apply to **all** tools and projects.
- `journal.md` — a dated log of important decisions and direction changes.

When one tool makes an important decision, it writes a short dated line in `journal.md`. The next tool (or the next session) reads it and continues — no context lost between tools.
