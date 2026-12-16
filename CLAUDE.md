# Agent Vault — Universal Governance Rules

> Mirror of `AGENTS.md` for Claude Code compatibility. Keep synced with `AGENTS.md`.
> Universal instructions for **all** AI coding agents (Antigravity, Claude Code, OpenCode, Codex, Cursor, or any `SKILL.md`-compatible client) operating inside `agent-vault` or reading its global skills.

## 1. Repository Architecture

`agent-vault` is an agent-agnostic, domain-isolated skill library using the cross-tool `skills/<skill-name>/SKILL.md` standard.

- `skills/` — Authoritative source for all skills (linked globally across agent clients via OS junctions/symlinks).
- `INBOX.md` & `inbox-media/` — Staging queue for raw YouTube links, Instagram Reel notes/screenshots, GitHub skill repos, and component snippets.
- `scripts/` — Idempotent OS bootstrap scripts (`bootstrap-windows.ps1`, `bootstrap-unix.sh`).
- `BOOTSTRAP.md` — OS-detection runbook for linking `skills/` on any new machine.
- `CLAUDE.md` — Exact mirror of `AGENTS.md` for Claude Code compatibility. **Keep `CLAUDE.md` synced whenever `AGENTS.md` changes.**

## 2. Progressive Disclosure & Budget Rules

1. **Lean `SKILL.md`:** Keep every `skills/<domain>/SKILL.md` strictly **under 150 lines**. Never dump tutorials, checklists, or code blocks into `SKILL.md`.
2. **Sharp Frontmatter Isolation:** Every `SKILL.md` YAML frontmatter must keep `description` **under 1,024 characters** with explicit **USE WHEN** and **DO NOT USE WHEN** clauses so domains never collide.
3. **On-Demand References:** Store detailed rules, checklists, and snippets inside `skills/<domain>/references/`. Only load a reference file when the task matches its **Reference Routing Table** or **Flavor Selection Matrix** condition.

## 3. Conflict, Hygiene & Flavor Isolation Rules

1. **Hygiene vs. Aesthetic Triage (Rule A):**
   - General UI/UX hygiene (spacing, contrast, accessibility, form alignment, anti-slop checks) belongs ONLY in `skills/<domain>/references/anti-slop-baseline.md`. Merge novel rules there—never create duplicate audit files.
   - Distinct layout architectures, visual aesthetics, or interaction styles belong in standalone `skills/<domain>/references/flavor-<slug>.md` files and must be registered in that domain's **Flavor Selection Matrix**.
2. **Strict One-Flavor Isolation (Rule B):**
   - In UI domains (`ui-editorial-web`, `ui-utilitarian-app`), load **at most ONE** `flavor-*.md` file per task alongside `anti-slop-baseline.md`.
   - Never blend multiple flavors into generic output. Only load multiple flavors when the user explicitly requests multiple distinct design options (1-to-1 mapping: Option A = Flavor X, Option B = Flavor Y).
3. **Flavor Lifecycle Metadata (Rule C):**
   - Every `references/flavor-*.md` must begin with YAML frontmatter: `status` (`active | experimental | archived`), `vibe`, and `libraries`. Archive weak/superseded flavors instead of deleting history.

## 4. Maintenance & Linking

- Use `skills/vault-manager/SKILL.md` when asked to triage `INBOX.md`, install external GitHub skills, save component snippets, or audit line/character budgets.
- To link `skills/` globally on a new machine, follow `BOOTSTRAP.md`.
