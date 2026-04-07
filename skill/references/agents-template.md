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
| **核心信念** | `docs/core-beliefs.md` |
| **开发计划** | `docs/PLANS.md` |
| **任务进度** | `docs/progress.md` |
| **功能清单** | `docs/feature-list.md` |
| **宪法** | `openspec/base.md` |
| **活跃变更** | `openspec/changes/` |
| **变更归档** | `openspec/changes/archive/` |
| **验证脚本** | `.harness/verify.sh` |
| **工具参考** | `docs/references/` |

## 项目结构

```
./
├── AGENTS.md          # 本文件 — 入口和索引
├── src/               # 源代码
├── tests/             # 测试
├── docs/              # 所有文档
│   ├── ARCHITECTURE.md
│   ├── core-beliefs.md
│   ├── PLANS.md
│   └── references/
├── .harness/          # 验证工具（不导入 src/）
│   └── verify.sh
└── openspec/          # OpenSpec 规范
    ├── base.md        # 基础规范（宪法）
    └── changes/       # 变更提案
```

## Architecture Laws

| Law | 描述 | 状态 |
|-----|------|------|
| Law 1 | src/ vs .harness/ 隔离 | ✓ |
| Law 2 | Agent 写代码，人定方向 | ✓ |
| Law 3 | 配置管理（env / config） | ✓ |
| Law 4 | 核心域纯度 | ✓ |

## Verification

```bash
bash .harness/verify.sh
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

# 完整验证
bash .harness/verify.sh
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
