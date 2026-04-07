# harness-init

> OpenCode Skill — 一键脚手架：为 AI 驱动开发创建规范化的项目结构

Scaffold a new project with AGENTS.md (path-mapping index), docs/, and OpenSpec spec-driven workflow.

## 设计哲学

来自 OpenAI 和 Anthropic 工程实践的三个核心原则：

| 原则 | 来源 | 说明 |
|---|---|---|
| **AGENTS.md = 地图，不是百科全书** | OpenAI Harness (2026.02) | ~100行，做路径映射 + 硬边界 + 验证命令 |
| **仓库 = 唯一真相源** | OpenAI Harness (2026.02) | Agent 看不到的东西不存在 |
| **闭环验证** | 工程实践验证 | Agent 内置 lsp_diagnostics + /review-work |

## 生成什么

```
your-project/
├── AGENTS.md              # Agent 入口地图（~100行）+ Mandatory Gates
├── src/                   # 源代码
├── tests/                 # 测试
├── docs/                  # 详细文档（AGENTS.md 指向这里）
│   ├── ARCHITECTURE.md    # 系统架构 + Laws
│   ├── constitution.md    # 项目宪法（Article I-VI + 自检）
│   ├── core-beliefs.md    # 核心信念
│   ├── workflow.md        # Agent 决策树（if-then 规则）
│   ├── PLANS.md           # 开发路线图
│   └── references/        # 工具链参考
├── .harness/              # 验证工具（可选）
│   └── verify.sh          # 质量门禁脚本
└── openspec/              # OpenSpec 规范（由 openspec init 创建）
    ├── config.yaml        # 项目配置（context + rules 注入）
    ├── specs/             # Source of truth（系统行为规格）
    └── changes/           # 变更提案
        └── archive/       # 已完成变更
```

> **Note**: `.harness/verify.sh` 是可选的。OmC 自带 `lsp_diagnostics` + `/review-work` 验证能力，大多数项目不需要额外脚本。

## 前置依赖

### OpenSpec CLI（必需）

```bash
npm install -g @fission-ai/openspec@latest
```

harness-init 使用 OpenSpec 提供的 slash commands 驱动规范工作流：

| 命令 | 用途 |
|------|------|
| `/opsx:propose` | 创建变更提案（proposal + specs + design + tasks） |
| `/opsx:apply` | 从 tasks 逐步实现 |
| `/opsx:archive` | 归档已完成变更，合并 delta specs |

> OpenSpec 支持 20+ AI 编码工具（Claude Code, Cursor, Windsurf, OpenCode 等）。详见 [OpenSpec 文档](https://github.com/Fission-AI/OpenSpec)。

### oh-my-opencode

```bash
# 参见 https://github.com/code-yeongyu/oh-my-opencode
```

## 安装 harness-init

### 方式 1：npx skills add（推荐，一键安装）

通过 [skills.sh](https://skills.sh/) 生态安装，支持 OpenCode、Claude Code、Cursor、Copilot、Gemini 等 40+ Agent：

```bash
npx skills add AI-Beans/harness-init-skill --skill harness-init -g
```

`-g` 全局安装到 `~/.agents/skills/harness-init/`，自动 symlink 到已安装的 Agent 目录。

> 不指定 `--skill` 会进入交互式选择。详见 [skills.sh](https://skills.sh/)

### 方式 2：手动克隆

```bash
cd ~/.agents/skills
git clone https://github.com/AI-Beans/harness-init-skill.git harness-init
```

### 方式 3：手动放置

```bash
mkdir -p ~/.agents/skills/harness-init
# 将 skill/ 目录下的 SKILL.md 和 references/ 复制到 ~/.agents/skills/harness-init/
```

OpenCode 会自动发现并加载这个 skill。

## 使用

在任何目录下打开 OpenCode，说：

> "帮我初始化一个新项目"
> "init project"
> "scaffold"

Skill 会交互式地问几个问题，然后一键生成完整脚手架 + 初始化 OpenSpec。

### 支持的语言

| 语言 | Linter | Type Check | Test | Coverage |
|---|---|---|---|---|
| Python | ruff | mypy | pytest | pytest-cov |
| Node.js | eslint | tsc | vitest | v8 coverage |
| Go | — | go vet | go test | — |
| Rust | clippy | cargo check | cargo test | tarpaulin |
| Minimal | — | — | — | — |

### 工作流概览

```
/opsx:propose ──► /opsx:apply ──► /opsx:archive
     │                 │               │
  创建提案         逐步实现        归档 + 合并 specs
  (proposal +     (按 tasks.md   (移到 archive/)
   specs +         逐个完成)
   design +
   tasks)
```

> 简单 Bug 修复可以跳过提案流程，直接修复 + 测试。详见生成的 `docs/workflow.md`。

## Skill 结构

```
harness-init-skill/
├── skill/
│   ├── SKILL.md                       # Skill 定义
│   └── references/                    # 模板文件
│       ├── agents-template.md         # AGENTS.md 模板
│       ├── constitution-template.md   # docs/constitution.md 宪法模板
│       ├── architecture-template.md   # docs/ARCHITECTURE.md 架构模板
│       ├── beliefs-template.md        # docs/core-beliefs.md 信念模板
│       ├── workflow-template.md       # docs/workflow.md 工作流模板
│       ├── plans-template.md          # docs/PLANS.md 计划模板
│       └── verify-template.sh         # .harness/verify.sh 多语言模板
├── install.sh                         # 手动安装脚本
└── LICENSE                            # MIT
```

## License

MIT
