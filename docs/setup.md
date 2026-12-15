# Setup — from scratch

1. **Pick a workspace root** — one folder that holds all your projects (e.g. `~/work`).
2. **Add the root registry** — copy `template/REGISTRY.md` there. It's one table: *Project | Folder | Purpose | Status*. Keep it as the single source of truth.
3. **Add the shared bridge** — copy `template/shared-memory/` to the root. This is what every AI tool reads/writes:
   - `rules.md` — rules that apply to all tools/projects.
   - `journal.md` — a dated log of important decisions, so any tool can continue with the same context.
4. **Create a project** — copy `template/projects/example-project/` and rename it. Inside:
   - `CLAUDE.md` / `AGENTS.md` — this project's rules (same content, two filenames for two tool families).
   - `memory/MEMORY.md` — the index: one line per fact.
   - `memory/*.md` — one fact per file (see `example-fact.md`).
5. **Add the launcher** — copy `template/launcher.sh`, make it executable (`chmod +x`), and edit the menu to list your projects. Running it = pick a project → open your agent there.
6. **Work:**
   - Small task → just do it.
   - New/big/style-sensitive → write a **brief** (`docs/brief-template.md`).
   - Repeated production → use a **pipeline** (`docs/pipeline.md`).
7. **On close → back up:** commit + push code and memory to git. Nothing stays unsaved.

> Start minimal. You don't need all 7 parts on day one — add each when you feel the pain it solves.
