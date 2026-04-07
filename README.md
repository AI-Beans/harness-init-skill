# 如何使用 harness-init

**harness-init** = 一键脚手架工具，为 AI 驱动开发创建规范化的项目结构。

---

## 前置依赖

```bash
# 1. 安装 OpenSpec CLI（必需）
npm install -g @fission-ai/openspec@latest

# 2. 安装 harness-init skill
npx skills add AI-Beans/harness-init-skill --skill harness-init -g
# 或手动：bash install.sh --user

# 3. 确认安装成功
openspec list
```

---

## 快速开始（3 步）

### 第 1 步：告诉 AI "帮我初始化一个新项目"

在目标目录下打开 OpenCode，说：

> "初始化一个新项目：Python FastAPI，URL 短链接服务，测试用 pytest"

AI 会交互式地问 7 个问题，然后一键生成全部脚手架。

### 第 2 步：启动第一个功能

> "/opsx:propose shorten-api"

OpenSpec 自动生成 4 个文档：
- `proposal.md` — 为什么做
- `design.md` — 怎么实现
- `specs/` — 具体需求（Given/When/Then 格式）
- `tasks.md` — 任务清单

### 第 3 步：实现 → 归档

```
/opsx:apply          # 逐步完成 tasks.md 任务（严格按 TDD 顺序）
/opsx:archive        # 归档 + 合并 spec
```

---

## 完整生命周期流程图

```
┌─────────────────────────────────────────────────────┐
│                    项目初始化                       │
│  harness-init 生成 AGENTS.md + docs/ + openspec/   │
└─────────────────────────┬───────────────────────────┘
                          ↓
┌─────────────────────────────────────────────────────┐
│                   功能提案                           │
│  /opsx:propose <feature-name>                     │
│  → 生成 proposal + design + specs + tasks         │
│                                                      │
│  ⚡ Step 1.5: 审查提案质量（防止归档被拒）           │
└─────────────────────────┬───────────────────────────┘
                          ↓
┌─────────────────────────────────────────────────────┐
│                  选择执行路径                         │
│  tasks ≤ 8 个？ → 快速路径：/opsx:apply           │
│  tasks > 8 个？ → 完整路径：Prometheus + /start-work │
└─────────────────────────┬───────────────────────────┘
                          ↓
┌─────────────────────────────────────────────────────┐
│                  实现 + 测试                         │
│  严格 TDD 顺序:                                     │
│  1. 写测试 → 运行确认 RED                          │
│  2. 写实现 → 运行确认 GREEN                        │
│  3. 重构                                          │
└─────────────────────────┬───────────────────────────┘
                          ↓
┌─────────────────────────────────────────────────────┐
│                   自检（Gate 3）                    │
│  □ 所有测试通过？                                   │
│  □ 无硬编码（Law 3）？                            │
│  □ domain/ 未导入 infrastructure/（Law 4）？      │
│  □ tasks.md 所有 checkbox 已勾选？                 │
└─────────────────────────┬───────────────────────────┘
                          ↓
┌─────────────────────────────────────────────────────┐
│                   归档                             │
│  /opsx:archive                                    │
│  → OpenSpec 强制验证 spec 含 SHALL/MUST           │
│  → delta specs 合并到 openspec/specs/             │
│  → 变更移到 archive/                               │
└─────────────────────────────────────────────────────┘
```

---

## AGENTS.md 中的强制门禁（Mandatory Gates）

AI 在开始写代码前必须遵守这 3 道门：

### Gate 1：写代码前必读

- `docs/constitution.md` — 6 条宪法，每条都是硬约束
- `docs/ARCHITECTURE.md` — 必须符合 4 层架构
- `openspec/changes/` — 如果没有提案，先运行 `/opsx:propose`

### Gate 2：实现过程中

- API 契约先于 handler 代码定义
- 配置写入 `src/config/` 或 env — 禁止硬编码
- **测试必须在实现之前写**（TDD 顺序）

### Gate 3：提交前必检

- 所有测试通过
- 如果改了架构 → 更新 `docs/ARCHITECTURE.md`
- 如果完成了功能 → 运行 `/opsx:archive`
- **domain/ 不得导入 infrastructure/ 或 config/**（Law 4 纯度检查）

**违反任何门禁 = 停止并修复，再继续。**

---

## 快速修复流程（Bug 修复、小改动）

不需要提案，直接：

1. 修复代码
2. 写测试覆盖 bug 场景
3. 确认测试通过
4. 自检：无新硬编码、domain 层未被污染
5. commit

---

## 验证脚本（可选）

如果想在 CI 中强制门禁，创建 `.harness/verify.sh`：

```bash
# 在项目根目录运行
bash .harness/verify.sh
```

验证 3 个 Gate：
1. **架构纯度** — domain/ 不导入 infrastructure/config（grep 检查）
2. **代码质量** — lint + type-check + tests
3. **TDD 顺序** — git log 检查测试是否先于实现提交（警告，不 fail）

---

## 目录结构

```
your-project/
├── AGENTS.md              # AI 入口地图 + Mandatory Gates
├── src/                   # 源代码
│   ├── domain/           # 纯业务逻辑（Law 4：无外部依赖）
│   ├── infrastructure/    # DB、IO、外部服务
│   ├── presentation/      # API 路由
│   └── config/           # 配置
├── tests/
│   ├── unit/
│   └── integration/
├── docs/
│   ├── ARCHITECTURE.md   # 系统架构 + Laws
│   ├── constitution.md    # 项目宪法（Article I-VI）
│   ├── core-beliefs.md   # 核心信念
│   ├── workflow.md       # AI 决策树
│   └── PLANS.md
└── openspec/
    ├── config.yaml        # 项目配置 + 规则
    ├── specs/             # 规范基准（source of truth）
    └── changes/           # 活跃变更 + archive/
```

---

## 常见问题

**Q: "我不知道该走哪个路径"**
A: 按「新功能流程」走，安全优先。不确定就用完整路径。

**Q: "proposal 质量不好怎么办"**
A: Step 1.5 质量审查。检查：错字、SHALL/MUST 缺失、成功标准模糊。有问题直接改。

**Q: "OpenSpec archive 被拒绝了"**
A: spec 文件中每个 Requirement 必须含 SHALL 或 MUST。打开 `openspec/changes/<feature>/specs/**/*.md`，修复后重试。

**Q: "domain 层需要外部数据怎么办"**
A: 通过参数注入，不要直接导入 config/。正确：`create_url(default_expiry_days=365)`，错误：`from src.config import settings`

**Q: "npx skills add 找不到 harness-init"**
A: 仓库结构问题。用 `bash install.sh --user` 手动安装，或 `npx skills add AI-Beans/harness-init-skill --skill harness-init -g --full-depth`

---

## 对应关系

| 场景 | 操作 |
|---|---|
| 新项目脚手架 | harness-init |
| 新功能提案 | `/opsx:propose <name>` |
| 逐步实现 | `/opsx:apply` |
| 大型功能规划 | Tab → Prometheus → `/start-work` |
| 归档 | `/opsx:archive` |
| 质量验证 | `bash .harness/verify.sh` |
| Bug 修复 | 直接修复 + 测试 + commit |
