# SKILL.md

---
name: harness-init
description: Scaffold a new project with AGENTS.md (path-mapping index), docs/, and openspec/ structure for spec-driven AI development. Requires OpenSpec CLI. Triggers on: init project, new project, scaffold, setup project, create AGENTS.md, harness init, 项目初始化.
---

# Harness Init

Scaffold a new project for spec-driven AI development with OpenCode. Creates the "map, not encyclopedia" AGENTS.md + docs/ + OpenSpec structure in one interactive session.

## When to Use

- User says "init project", "new project", "scaffold", "create AGENTS.md"
- User wants to start a new project with proper AI agent infrastructure
- User asks how to set up a project for AI-driven development

## Philosophy

Three principles from OpenAI and Anthropic engineering:

1. **AGENTS.md = Map, not encyclopedia** (~100 lines, path mapping + laws + build commands)
2. **Repo = Single source of truth** (everything the agent can't see doesn't exist)
3. **Agent-native verification** (OmC's lsp_diagnostics + /review-work handles quality gates in-session)

## Prerequisites

**OpenSpec CLI must be installed:**

```bash
npm install -g @fission-ai/openspec@latest
```

This provides the `/opsx:propose`, `/opsx:apply`, `/opsx:archive` slash commands used throughout the workflow.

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

### Step 2: Initialize OpenSpec

Run OpenSpec init in the project directory:

```bash
cd {project-dir} && openspec init
```

This creates the standard OpenSpec structure:
```
openspec/
├── config.yaml         # Project configuration (context + rules)
├── specs/              # Source of truth (system behavior specs)
└── changes/            # Proposed updates (one folder per change)
    └── archive/        # Completed changes
```

After `openspec init`, **inject project rules** into `openspec/config.yaml` using the constitution articles the user chose. Example:

```yaml
schema: spec-driven

context: |
  Tech stack: {LANGUAGE} ({VERSION}), {FRAMEWORK}
  Package manager: {PACKAGE_MANAGER}
  Test framework: {TEST_FRAMEWORK}
  Build: {BUILD_COMMAND}
  Test: {TEST_COMMAND}

rules:
  proposal:
    - Include rollback plan
    - Identify affected modules and API changes
  specs:
    - Use Given/When/Then format for scenarios
  design:
    - Architecture must conform to docs/ARCHITECTURE.md layer diagram
  tasks:
    - Every task must have a corresponding test (Constitution Article II)
```

### Step 3: Create Directory Structure

```
{project}/
├── AGENTS.md
├── src/
├── tests/
├── docs/
│   ├── ARCHITECTURE.md
│   ├── constitution.md
│   ├── core-beliefs.md
│   ├── workflow.md
│   ├── PLANS.md
│   └── references/
└── openspec/          # Created by 'openspec init' in Step 2
```

Only create directories that don't already exist.

### Step 4: Generate Files

Generate each file using the templates in `references/`:

1. **AGENTS.md** — Use template from `references/agents-template.md`, fill in user's answers. **MUST include the Mandatory Gates section** — this is the key innovation: behavioral constraints embedded in the file that Agents actually read.
2. **docs/constitution.md** — Use template from `references/constitution-template.md`. Each Article includes a **自检** (self-check) prompt so the Agent can verify compliance.
3. **docs/ARCHITECTURE.md** — Use template from `references/architecture-template.md`
4. **docs/core-beliefs.md** — Use template from `references/beliefs-template.md`
5. **docs/workflow.md** — Use template from `references/workflow-template.md`. **MUST be an Agent decision tree** (if-then rules), not a human operation manual.
6. **docs/PLANS.md** — Use template from `references/plans-template.md`
7. **.harness/verify.sh** — ONLY if user opted in (Step 1 question 7). Use template from `references/verify-template.sh`, make executable

### Step 5: Initialize (if applicable)

If user confirmed and project is greenfield:

```bash
git init
git add -A
git commit -m "init: project scaffold with AGENTS.md + OpenSpec"
```

### Step 6: Verify

Confirm OpenSpec is properly configured:

```bash
openspec list
```

If .harness/verify.sh was created, also run it:
```bash
bash .harness/verify.sh
```

## Rules

- **OpenSpec CLI is REQUIRED** — the workflow depends on `/opsx:propose`, `/opsx:apply`, `/opsx:archive` slash commands
- AGENTS.md MUST include the **Mandatory Gates** section (3 gates: before coding, while implementing, before committing)
- Gate 2 MUST explicitly require tests BEFORE implementation (TDD: RED → GREEN), not alongside
- Gate 3 MUST include Law 4 purity check (domain/ MUST NOT import infrastructure/ or config/)
- AGENTS.md MUST stay under 120 lines
- Quick Navigation table MUST include paths to all docs/
- Constitution MUST have at least Article I and Article VI
- Constitution Article II MUST require TDD ordering (write failing test first, confirm RED, then implement)
- Constitution Articles MUST include **自检** (self-check) prompts
- workflow.md MUST be generated — it is the Agent's decision tree
- workflow.md MUST include dual execution paths (fast path: /opsx:apply for ≤8 tasks, full path: Prometheus + /start-work for >8 tasks)
- workflow.md MUST include Step 1.5: proposal quality review (prevent archive rejection)
- workflow.md MUST reference `/opsx:` commands as the primary workflow
- OpenSpec config.yaml MUST include project context and rules
- Never overwrite existing files without asking
- Brownfield projects: only add what's missing, don't restructure
- .harness/verify.sh is OPTIONAL — only create when user explicitly opts in

## References

- `references/agents-template.md` — AGENTS.md template with placeholders
- `references/constitution-template.md` — docs/constitution.md template
- `references/architecture-template.md` — docs/ARCHITECTURE.md template
- `references/beliefs-template.md` — docs/core-beliefs.md template
- `references/workflow-template.md` — docs/workflow.md (Agent decision tree)
- `references/plans-template.md` — docs/PLANS.md template
- `references/verify-template.sh` — .harness/verify.sh template (optional, for CI/CD)
