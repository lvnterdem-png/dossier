# Dossier

A file-based system for running **many projects with AI coding agents** — without re-explaining your context in every new chat.

*Version **v0.2** · updated 2026-12-18 · see [CHANGELOG](CHANGELOG.md)*

> A *dossier* is an organized folder of everything known about a subject. Here, every project keeps its own dossier, so your agents pick up exactly where you left off.

## The problem
- Every new AI session starts with **zero memory** → you re-explain the project each time.
- You have **several projects** → their context lives in your head, scattered.
- You use **more than one AI tool** → each one "knows" separately; there's no shared brain.

**The fix:** keep context in your **file structure**, not in the chat. The model isn't the bottleneck — your files just aren't arranged for an agent to read in order.

## The 7 parts
1. **Root registry** — one file lists every project (name, folder, purpose, status).
2. **A brain per project** — each project has its own rules file (`CLAUDE.md` / `AGENTS.md`) + its own `memory/` folder.
3. **File-based memory** — an index + one-fact-per-file notes. Context survives the chat.
4. **Shared memory bridge** — one folder all your AI tools read and write: shared rules + a dated journal.
5. **Launcher** — pick a project from a menu → it opens in its own context.
6. **Brief template** — a structured handoff for new/big work (Goal / Context / Done-looks-like / Avoid / Check + "ask up to 5 questions first" + a status line).
7. **Pipeline + Walk test** — for repeated production: numbered steps (each output → next input) + an end-to-end "walk" before you ship.

Plus a **backup reflex**: when you say "I'm closing", sync code + memory to git.

## Quick start
```bash
# 1. download Dossier once (anywhere — here, your home folder)
cd ~ && git clone https://github.com/lvnterdem-png/dossier.git

# 2. go into YOUR workspace (where your projects live) —
#    the ONLY line you edit with your own path
cd ~/path/to/your-workspace

# 3. copy the template here (REGISTRY.md, launcher.sh, projects/, shared-memory/)
cp -r ~/dossier/template/. .

# 4. fill in REGISTRY.md and add your first project
```
Run steps 3–4 from **inside your workspace** (that's why they use the current folder, no path to retype). See [`docs/setup.md`](docs/setup.md) for the step-by-step.

## When to use it / when to skip
- **Use it** if you have several ongoing projects, repeat the same kind of work, or use multiple AI tools.
- **Skip it** for a one-off or a single tiny project — it's extra overhead. Start simple, add parts as you grow.

## Why it works
- Context lives in files, so work continues **even when the model or tool changes**.
- The agent knows *where to look* from the structure → no re-explaining every chat.
- You look at the same structure too → one order for both human and agent.

## Docs
- [`docs/setup.md`](docs/setup.md) — set it up from scratch
- [`docs/pipeline.md`](docs/pipeline.md) — Sequence + Walk test for repeated production
- [`docs/brief-template.md`](docs/brief-template.md) — the handoff template

## License
[MIT](LICENSE) — free to use, modify, and share.
