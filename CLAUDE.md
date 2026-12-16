# Agent Vault — Universal Governance Rules

> Mirror of `AGENTS.md` for Claude Code compatibility. Keep synced with `AGENTS.md`.
> Universal instructions for **all** AI coding agents (Antigravity, Claude Code, OpenCode, Codex, Cursor, or any `SKILL.md`-compatible client) operating inside `agent-vault` or reading its global skills & MCP registry.

## 1. Repository Architecture

`agent-vault` is an agent-agnostic, domain-isolated skill & MCP library using the cross-tool `skills/<skill-name>/SKILL.md` standard.

- `skills/` — Authoritative source for all skills (linked globally across agent clients via OS junctions/symlinks).
- `mcp/registry.json` — Canonical cross-agent MCP server registry using `${ENV_VAR}` placeholders (never commit secrets; store local keys in gitignored `.env`).
- `INBOX.md` & `inbox-media/` — Staging queue for raw YouTube links, Instagram Reel notes/screenshots, GitHub skill repos, and component snippets.
- `scripts/` — Idempotent OS bootstrap scripts (`bootstrap-windows.ps1`, `bootstrap-unix.sh`) linking `skills/` and compiling `mcp/registry.json` into Antigravity, Claude Code, and OpenCode.
- `BOOTSTRAP.md` — OS-detection runbook for linking skills and MCPs on any new machine.
- `CLAUDE.md` — Exact mirror of `AGENTS.md` for Claude Code compatibility. **Keep `CLAUDE.md` synced whenever `AGENTS.md` changes.**

## 2. Progressive Disclosure & Budget Rules

1. **Lean `SKILL.md`:** Keep every `skills/<domain>/SKILL.md` strictly **under 150 lines**. Never dump tutorials, checklists, or code blocks into `SKILL.md`.
2. **Sharp Frontmatter Isolation:** Every `SKILL.md` YAML frontmatter must keep `description` **under 1,024 characters** with explicit **USE WHEN** and **DO NOT USE WHEN** clauses so domains never collide.
3. **On-Demand References:** Store detailed rules, checklists, and snippets inside `skills/<domain>/references/`. Only load a reference file when the task matches its **Reference Routing Table** or **Flavor Selection Matrix** condition.

## 3. Mandatory Gatekeeper Workflow ("Honest Verdict -> Approval -> Install")

When a user pastes a YouTube/Reel/GitHub/tool link or asks to triage `INBOX.md`, **NEVER** mutate `skills/` or `mcp/registry.json` immediately:

1. **Phase 1 — Critical Audit (Read-Only):**
   - Extract the core tool/skill/MCP (using `extract_video_intel.py` for videos lacking transcripts or repo inspection for GitHub URLs), strictly honoring any user include/exclude notes.
   - Audit existing `skills/` and `mcp/registry.json` for overlap or redundancy.
   - Search the web for maintenance health, community feedback, context-token overhead, and hidden paywalls/OS prerequisites.
   - Deliver a concise **Honest Verdict**: (a) What it adds, (b) Overlap with existing vault items, (c) Pros/cons & maintenance health, and (d) Direct recommendation (`Add`, `Merge partial rules only`, or `Skip`), then **STOP and wait for user approval**.
2. **Phase 2 — Guided Installation (Only After Approval):**
   - Apply Rules A, B, and C (below) for skills, or add approved MCPs to `mcp/registry.json` (defaulting heavy/specialized servers like Blender or Premiere Pro to `"enabledByDefault": false`).
   - Re-run the OS bootstrap script and explicitly list any remaining **manual/GUI steps** (desktop software installs, Blender `.py` addon or Adobe CEP panel activation, API keys/OAuth, or blocked URLs).

## 4. Conflict, Hygiene & Flavor Isolation Rules

1. **Hygiene vs. Aesthetic Triage (Rule A):**
   - General UI/UX hygiene (spacing, contrast, accessibility, form alignment, anti-slop checks) belongs ONLY in `skills/<domain>/references/anti-slop-baseline.md`. Merge novel rules there—never create duplicate audit files.
   - Distinct layout architectures, visual aesthetics, or interaction styles belong in standalone `skills/<domain>/references/flavor-<slug>.md` files and must be registered in that domain's **Flavor Selection Matrix**.
2. **Strict One-Flavor Isolation (Rule B):**
   - In UI domains (`ui-editorial-web`, `ui-utilitarian-app`), load **at most ONE** `flavor-*.md` file per task alongside `anti-slop-baseline.md`.
   - Never blend multiple flavors into generic output. Only load multiple flavors when the user explicitly requests multiple distinct design options (1-to-1 mapping: Option A = Flavor X, Option B = Flavor Y).
3. **Flavor Lifecycle Metadata (Rule C):**
   - Every `references/flavor-*.md` must begin with YAML frontmatter: `status` (`active | experimental | archived`), `vibe`, and `libraries`. Archive weak/superseded flavors instead of deleting history.

## 5. Maintenance, Video Intelligence & Linking

- Use `skills/vault-manager/SKILL.md` for `INBOX.md` triage, critical link evaluation, skill/MCP installation, and vault audits.
- When a video lacks a transcript or hides details on screen, run `skills/vault-manager/scripts/extract_video_intel.py` using its local `.venv` Python interpreter.
- Use `skills/mcp-ops/SKILL.md` when toggling MCP servers (`playwright`, `21st`, Blender/NLE servers) or configuring `@aceternity/*` / `@magicui/*` registries via `shadcn`.
- To link `skills/` and compile `mcp/registry.json` on a new machine, follow `BOOTSTRAP.md`.
