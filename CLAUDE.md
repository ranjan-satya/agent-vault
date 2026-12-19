# Agent Vault — Universal Governance Rules

> Mirror of `AGENTS.md` for Claude Code compatibility. Keep synced with `AGENTS.md`.
> Universal instructions for **all** AI coding agents (Antigravity, Claude Code, OpenCode, Codex, Cursor, or any `SKILL.md`-compatible client) operating inside `agent-vault` or reading its global skills & MCP registry.

## 1. Repository Architecture

`agent-vault` is an agent-agnostic, domain-isolated skill & MCP library using the cross-tool `skills/<skill-name>/SKILL.md` standard.

- `skills/` — Authoritative source for all skills (linked globally across agent clients via OS junctions/symlinks).
- `agents/` — Authoritative source for read-only custom subagents (`@design-critic`, `@architecture-auditor`, `@first-principles-mentor`) linked across Antigravity, Claude Code, and OpenCode.
- `mcp/registry.json` — Canonical cross-agent MCP server registry using `${ENV_VAR}` placeholders (never commit secrets; store local keys in gitignored `.env`).
- `INBOX.md` & `inbox-media/` — Staging queue for raw YouTube links, Instagram Reel notes/screenshots, GitHub skill repos, and component snippets.
- `scripts/` — Idempotent OS bootstrap scripts (`bootstrap-windows.ps1`, `bootstrap-unix.sh`) linking `skills/` and compiling `mcp/registry.json` into Antigravity, Claude Code, and OpenCode.
- `BOOTSTRAP.md` — OS-detection runbook for linking skills and MCPs on any new machine.
- `CLAUDE.md` — Exact mirror of `AGENTS.md` for Claude Code compatibility. **Keep `CLAUDE.md` synced whenever `AGENTS.md` changes.**

## 2. Progressive Disclosure & Budget Rules

1. **Lean `SKILL.md`:** Keep every `skills/<domain>/SKILL.md` strictly **under 150 lines**. Never dump tutorials, checklists, or code blocks into `SKILL.md`.
2. **Sharp Frontmatter Isolation:** Every `SKILL.md` YAML frontmatter must keep `description` **under 1,024 characters** with explicit **USE WHEN** and **DO NOT USE WHEN** clauses so domains never collide.
3. **On-Demand References:** Store detailed rules, checklists, and snippets inside `skills/<domain>/references/`. Only load a reference file when the task matches its **Reference Routing Table** or **Flavor Selection Matrix** condition.

## 3. Domain Taxonomy Governance (Anti-Fragmentation Lock)

1. **Prefer Existing Domains Over New Folders:** Treat the current top-level `skills/` folders as a fixed core taxonomy. Route new videos, skills, or MCP servers into an existing domain's `references/` folder (or `mcp/registry.json` under `mcp-ops`) first rather than creating a new top-level directory.
2. **Flag Ambiguity & Propose Options:** When a new item spans two domains or fits no existing domain cleanly, explicitly highlight the ambiguity in Phase 1 and present placement options (e.g., *Option A: `references/<slug>.md` inside `<existing-domain>`* vs. *Option B: new top-level `<proposed-domain>`*) with pros/cons for agent routing accuracy.
3. **Hard Lock on New Top-Level Categories:** Never create a new directory under `skills/` automatically. A new top-level domain requires BOTH: (a) no existing domain fits without diluting its `USE WHEN / DO NOT USE WHEN` boundaries, AND (b) explicit user approval of the exact category name. When approved, immediately update neighboring domains' `DO NOT USE WHEN` clauses so triggers remain mutually exclusive.

## 4. Mandatory Gatekeeper Workflow ("Honest Verdict -> Approval -> Install")

When a user pastes a YouTube/Reel/GitHub/tool link or asks to triage `INBOX.md`, **NEVER** mutate `skills/` or `mcp/registry.json` immediately:

1. **Phase 1 — Critical Audit (Read-Only):**
   - Extract the core tool/skill/MCP (`extract_video_intel.py` for videos lacking transcripts or repo inspection for GitHub URLs), strictly honoring any user include/exclude notes.
   - Audit existing `skills/` and `mcp/registry.json` for overlap, redundancy, and taxonomy fit/ambiguity.
   - Search the web for maintenance health, community feedback, context-token overhead, and hidden paywalls/OS prerequisites.
   - Deliver a concise **Honest Verdict**: (a) What it adds, (b) Overlap & domain fit/ambiguity options, (c) Pros/cons & maintenance health, and (d) Direct recommendation (`Add`, `Merge partial rules only`, or `Skip`), then **STOP and wait for user approval**.
2. **Phase 2 — Guided Installation (Only After Approval):**
   - Respect the **Domain Taxonomy Lock**, apply Rules A, B, and C (below) for skills, or add approved MCPs to `mcp/registry.json` (defaulting heavy/specialized servers like Blender or Premiere Pro to `"enabledByDefault": false`).
   - Re-run the OS bootstrap script and explicitly list any remaining **manual/GUI steps** (desktop software installs, Blender `.py` addon or Adobe CEP panel activation, API keys/OAuth, or blocked URLs).

## 5. Conflict, Hygiene & Flavor Isolation Rules

1. **Hygiene vs. Aesthetic Triage (Rule A):**
   - General UI/UX hygiene (spacing, contrast, accessibility, form alignment, anti-slop checks) belongs ONLY in `skills/<domain>/references/anti-slop-baseline.md`. Merge novel rules there—never create duplicate audit files.
   - Distinct layout architectures, visual aesthetics, or interaction styles belong in standalone `skills/<domain>/references/flavor-<slug>.md` files and must be registered in that domain's **Flavor Selection Matrix**.
2. **Strict One-Flavor Isolation (Rule B):**
   - In UI domains (`ui-editorial-web`, `ui-utilitarian-app`), load **at most ONE** `flavor-*.md` file per task alongside `anti-slop-baseline.md`.
   - Never blend multiple flavors into generic output. Only load multiple flavors when the user explicitly requests multiple distinct design options (1-to-1 mapping: Option A = Flavor X, Option B = Flavor Y).
3. **Flavor Lifecycle Metadata (Rule C):**
   - Every `references/flavor-*.md` must begin with YAML frontmatter: `status` (`active | experimental | archived`), `vibe`, and `libraries`. Archive weak/superseded flavors instead of deleting history.
4. **Universal Component Defaults vs. Macro Flavors:**
   - Standard component-level micro-interactions (e.g., button press, toggle squash, tab pill glide, hold-to-confirm, skeleton handoff, button-to-progress, search expand, popovers, nav highlight stick-out) live once in `skills/ui-editorial-web/references/motion-craft.md` (**Section 6 — Standard Component Interaction Defaults**) with a **`Scope`** column.
   - Rows tagged **`App + Editorial`** apply automatically across **both** `ui-editorial-web` and `ui-utilitarian-app` whenever that component is rendered (respecting `prefers-reduced-motion` and zero animation on `100+/day` keyboard shortcuts). Rows tagged **`Editorial / Consumer only`** stay excluded from utilitarian apps, and macro hero/page aesthetics remain isolated in `flavor-*.md`.
5. **Reference-Grounded Options & 2D-First / Opt-In 3D Gate (Persistent):**
   - Whenever proposing UI design options, layout concepts, or interaction choices to the user, **ALWAYS** consult `skills/ui-editorial-web/references/design-references.md` (alongside the domain's **Flavor Selection Matrix** and `curated-components.md`) and anchor options to stored references.
   - Present **2D options first**. If 3D cursor tilt or WebGL depth would genuinely suit the concept, ask the user whether to opt into 3D before loading `skills/ui-editorial-web/references/opt-in-3d-hero.md`.

## 6. Maintenance, Video Intelligence & Linking

- Use `skills/vault-manager/SKILL.md` for `INBOX.md` triage, critical link evaluation, skill/MCP installation, and vault audits.
- When a video lacks a transcript or hides details on screen, run `skills/vault-manager/scripts/extract_video_intel.py` using its local `.venv` Python interpreter.
- Use `skills/mcp-ops/SKILL.md` when toggling MCP servers (`playwright`, `21st`, Blender/NLE servers) or configuring `@aceternity/*` / `@magicui/*` registries via `shadcn`.
- To link `skills/` and compile `mcp/registry.json` on a new machine, follow `BOOTSTRAP.md`.
