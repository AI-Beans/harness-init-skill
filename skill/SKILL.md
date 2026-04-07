---
name: harness-init
description: Scaffold a new project with AGENTS.md (path-mapping index), docs/, and openspec/ structure for spec-driven AI development. Optionally creates .harness/verify.sh for CI/CD. Triggers on: init project, new project, scaffold, setup project, create AGENTS.md, harness init, 项目初始化.
---

# Harness Init

Scaffold a new project for spec-driven AI development with OpenCode. Creates the "map, not encyclopedia" AGENTS.md + supporting structure in one interactive session.

## When to Use

- User says "init project", "new project", "scaffold", "create AGENTS.md"
- User wants to start a new project with proper AI agent infrastructure
- User asks how to set up a project for AI-driven development

## Philosophy

Three principles from OpenAI and Anthropic engineering:

1. **AGENTS.md = Map, not encyclopedia** (~100 lines, path mapping + laws + build commands)
2. **Repo = Single source of truth** (everything the agent can't see doesn't exist)
3. **Agent-native verification** (OmC's lsp_diagnostics + /review-work handles quality gates in-session)

## Workflow

### Step 1: Ask the User

Gather project info via `question` tool or direct chat. Ask:

1. **Project name** — what are we building?
2. **Project type** — web app / CLI tool / library / API / other?
3. **Language & framework** — Python/Node.js/Go/Rust/other? Which framework?
4. **Build tool** — npm/pnpm/uv/pip/cargo/go?
5. **Test framework** — pytest/jest/vitest/cargo test/other?
6. **Constitution rules** — accept defaults or customize? (show defaults, let user edit)
7. **CI verify script?** — create .harness/verify.sh for CI/CD and pre-commit hooks? (default: no, OmC handles verification)

> If the directory already has files (brownfield), skip scaffold creation for existing items. Only create what's missing.

### Step 1.5: Auto-detect OpenSpec

After gathering user info, check if OpenSpec is available:
```bash
which openspec || npm list -g @fission-ai/openspec 2>/dev/null
```
- If found → use `/opsx:propose` and `/opsx:archive` in workflow.md
- If not found → workflow.md will use manual `mkdir + touch` fallback for openspec operations

Inform user of the result.

### Step 2: Create Directory Structure

```
{project}/
├── AGENTS.md
├── src/
├── tests/
├── docs/
│   ├── ARCHITECTURE.md
│   ├── core-beliefs.md
│   ├── workflow.md
│   ├── PLANS.md
│   └── references/
└── openspec/
    ├── base.md
    └── changes/
        └── archive/
```

Only create directories that don't already exist.

### Step 3: Generate Files

Generate each file using the templates in `references/`:

1. **AGENTS.md** — Use template from `references/agents-template.md`, fill in user's answers. **MUST include the Mandatory Gates section** — this is the key innovation: behavioral constraints embedded in the file that Agents actually read.
2. **openspec/base.md** — Use template from `references/constitution-template.md`. Each Article now includes a **自检** (self-check) prompt so the Agent can verify compliance.
3. **docs/ARCHITECTURE.md** — Use template from `references/architecture-template.md`
4. **docs/core-beliefs.md** — Use template from `references/beliefs-template.md`
5. **docs/workflow.md** — Use template from `references/workflow-template.md`. **MUST be an Agent decision tree** (if-then rules), not a human operation manual.
6. **docs/PLANS.md** — Use template from `references/plans-template.md`
7. **.harness/verify.sh** — ONLY if user opted in (Step 1 question 7). Use template from `references/verify-template.sh`, make executable

### Step 4: Initialize (if applicable)

If user confirmed and project is greenfield:

```bash
git init
git add -A
git commit -m "init: project scaffold with AGENTS.md + openspec"
```

### Step 5: Verify

If .harness/verify.sh was created, run it to confirm it works:
```bash
bash .harness/verify.sh
```

Otherwise, confirm OmC can read AGENTS.md and find the docs/ paths.

## Rules

- AGENTS.md MUST include the **Mandatory Gates** section (3 gates: before coding, while implementing, before committing)
- AGENTS.md MUST stay under 120 lines
- Quick Navigation table MUST include paths to all docs/
- Constitution MUST have at least Article I and Article VI
- Constitution Articles MUST include **自检** (self-check) prompts — each article must tell the Agent how to verify compliance
- docs/workflow.md MUST be generated — it is the Agent's decision tree (not a human manual)
- workflow.md MUST use if-then decision tree format, not step-by-step human instructions
- Auto-detect OpenSpec availability — don't ask user, just detect
- Never overwrite existing files without asking
- Brownfield projects: only add what's missing, don't restructure
- .harness/verify.sh is OPTIONAL — only create when user explicitly opts in

## References

- `references/agents-template.md` — AGENTS.md template with placeholders
- `references/constitution-template.md` — openspec/base.md template
- `references/architecture-template.md` — docs/ARCHITECTURE.md template
- `references/beliefs-template.md` — docs/core-beliefs.md template
- `references/workflow-template.md` — docs/workflow.md (OpenSpec + OmC workflow guide)
- `references/plans-template.md` — docs/PLANS.md template
- `references/verify-template.sh` — .harness/verify.sh template (optional, for CI/CD)
