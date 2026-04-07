# harness-init

> OpenCode Skill — 一键脚手架：为 AI 驱动开发创建规范化的项目结构

Scaffold a new project with AGENTS.md (path-mapping index), docs/, .harness/verify.sh, and openspec/ structure for spec-driven AI development.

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
├── AGENTS.md              # Agent 入口地图（~100行）
├── src/                   # 源代码
├── tests/                 # 测试
├── docs/                  # 详细文档（AGENTS.md 指向这里）
│   ├── ARCHITECTURE.md    # 系统架构 + Laws
│   ├── core-beliefs.md    # 核心信念
│   ├── workflow.md        # OpenSpec + OmC 工作流指引
│   ├── PLANS.md           # 开发路线图
│   └── references/        # 工具链参考
├── .harness/              # 验证工具（可选）
│   └── verify.sh          # 质量门禁脚本
└── openspec/              # OpenSpec 规范
    ├── base.md            # 项目宪法
    └── changes/           # 变更提案
        └── archive/       # 已完成变更
```

> **Note**: `.harness/verify.sh` 是可选的。OmC 自带 `lsp_diagnostics` + `/review-work` 验证能力，大多数项目不需要额外脚本。

## 前置依赖

### OpenSpec CLI（推荐安装）

```bash
npm install -g @fission-ai/openspec
```

安装后，OpenCode 中可使用 `/opsx:propose`、`/opsx:apply`、`/opsx:archive` 等 slash command 驱动规范工作流。

> **不安装也能用** — harness-init 会自动检测。未安装时，`docs/workflow.md` 会使用手动 `mkdir + touch` 方式创建 openspec 结构。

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

Skill 会交互式地问你 7 个问题，然后一键生成完整脚手架。

### 支持的语言

| 语言 | Linter | Type Check | Test | Coverage |
|---|---|---|---|---|
| Python | ruff | mypy | pytest | pytest-cov |
| Node.js | eslint | tsc | vitest | v8 coverage |
| Go | golangci-lint | — | go test | go cover |
| Rust | cargo clippy | — | cargo test | tarpaulin |
| Minimal | 自定义 | 自定义 | 自定义 | — |

## 支持棕地项目

如果目录已有文件，skill 只创建缺失的部分，不会覆盖或重构现有结构。

## 理论依据

- [OpenAI — Harness Engineering](https://openai.com/zh-Hans-CN/index/harness-engineering/) — AGENTS.md = 地图
- [Anthropic — Harness Design for Long-Running Apps](https://www.anthropic.com/engineering/harness-design-long-running-apps) — 三 Agent 架构
- [OpenSpec (37K⭐)](https://github.com/Fission-AI/OpenSpec) — 规范驱动开发
- [Oh-My-OpenCode (50K⭐)](https://github.com/code-yeongyu/oh-my-opencode) — 多 Agent 编排框架

## 目录结构（本仓库）

```
harness-init/
├── README.md                         # 本文件
├── skill/                            # OpenCode Skill 文件
│   ├── SKILL.md                      # Skill 定义（触发条件 + 工作流）
│   └── references/                   # 模板文件
│       ├── agents-template.md        # AGENTS.md 模板
│       ├── architecture-template.md  # docs/ARCHITECTURE.md 模板
│       ├── beliefs-template.md       # docs/core-beliefs.md 模板
│       ├── constitution-template.md  # openspec/base.md 宪法模板
│       ├── plans-template.md         # docs/PLANS.md 模板
│       ├── verify-template.sh        # .harness/verify.sh 多语言模板
│       └── workflow-template.md      # docs/workflow.md 工作流指引模板
└── LICENSE                           # MIT
```

## License

MIT
