# AGENTS.md Template

Replace `{placeholders}` with actual values during generation.

---

```markdown
# {PROJECT_NAME}

> {ONE_LINE_DESCRIPTION}

## Quick Navigation

| 用途 | 路径 |
|------|------|
| **系统架构** | `docs/ARCHITECTURE.md` |
| **项目宪法** | `docs/constitution.md` |
| **核心信念** | `docs/core-beliefs.md` |
| **开发计划** | `docs/PLANS.md` |
| **工作流指引** | `docs/workflow.md` |
| **活跃变更** | `openspec/changes/` |
| **规范基准** | `openspec/specs/` |
| **变更归档** | `openspec/changes/archive/` |

## ⚠️ Mandatory Gates — Agent MUST follow these in order

### Gate 1: Before writing ANY production code

Read these files and respect their constraints:
1. **`docs/constitution.md`** — every Article is a binding rule, not a suggestion
2. **`docs/ARCHITECTURE.md`** — your code MUST fit the layer diagram
3. **`openspec/changes/`** — if no proposal exists for this feature → run `/opsx:propose {feature-name}` FIRST

### Gate 2: While implementing

4. API contracts (request/response shape) MUST be defined before handler code
5. Configuration goes to `src/config/` or env — NO hardcoded values (Law 3)
6. **Tests written BEFORE implementation** — write failing test → confirm RED → write implementation → confirm GREEN (Constitution Article II). Simultaneous generation of test + implementation is a violation.

### Gate 3: Before committing

7. All tests pass — no test = no commit
8. If you changed architecture → UPDATE `docs/ARCHITECTURE.md`
9. If you completed a feature → run `/opsx:archive` to finalize and archive
10. **Law 4 purity check**: `domain/` MUST NOT import `infrastructure/` or `config/` — verify before committing

**Violation of any gate = STOP and fix before proceeding.**

## Architecture Laws

| Law | 描述 | 状态 |
|-----|------|------|
| Law 1 | src/ vs .harness/ 隔离 | ✓ |
| Law 2 | Agent 写代码，人定方向 | ✓ |
| Law 3 | 配置管理（env / config） | ✓ |
| Law 4 | 核心域纯度 | ✓ |

## Verification

```bash
{TEST_COMMAND}
```

## Agent Guidelines

### 可用工具
- **语言**: {LANGUAGE} ({VERSION})
- **包管理**: {PACKAGE_MANAGER}

### 构建/测试命令

```bash
# 构建
{BUILD_COMMAND}

# 测试
{TEST_COMMAND}
```

### 代码风格
- {STYLE_RULE_1}
- {STYLE_RULE_2}
- {STYLE_RULE_3}

### 错误处理
- 总是显式处理错误
- 使用具体异常类型
- 永不静默吞异常
```
