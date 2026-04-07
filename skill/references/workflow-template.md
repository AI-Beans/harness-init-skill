# Workflow Template (docs/workflow.md)

This file is a **decision tree for Agents** — not a human manual. Agents should read this when they need to decide what process to follow.

---

```markdown
# Agent 工作流决策树

本文件帮助 Agent 决定：面对一个任务时，应该走哪条流程。

OpenSpec CLI 提供 `/opsx:propose`、`/opsx:apply`、`/opsx:archive` 等 slash commands，
用于创建提案、实现任务、归档变更。这些命令由 OpenSpec 自动生成，Agent 可直接调用。

## 第一步：判断任务类型

```
收到任务
  ├── 是新功能 / 大改动（涉及多个模块或新增 API）？
  │   └── → 走「新功能流程」
  │
  ├── 是 Bug 修复 / 小调整（改动 < 3 个文件）？
  │   └── → 走「快速修复流程」
  │
  └── 不确定？
      └── → 按「新功能流程」走，安全优先
```

## 新功能流程 — 先创建提案

### Step 1: 创建提案 (MANDATORY — 跳过 = 违规)

在写代码之前，必须先定义"做什么"。

运行:
```
/opsx:propose {feature-name}
```

OpenSpec 会自动创建 `openspec/changes/{feature-name}/` 并生成:
- `proposal.md` — 动机、范围、成功标准
- `specs/` — Delta specs（需求变更）
- `design.md` — 技术方案（复杂功能）
- `tasks.md` — 实现清单（checkboxes）

如果需要更精细的控制，可以用 expanded workflow:
- `/opsx:new {feature-name}` — 只创建脚手架
- `/opsx:continue` — 创建下一个产物
- `/opsx:ff` — 一次创建所有规划产物

### Step 1.5: 审查提案质量 (RECOMMENDED — 防止归档被拒)

`/opsx:propose` 是 AI 生成的，质量可能参差不齐。花 1 分钟检查:
- [ ] proposal.md 无错字、重复、格式混乱
- [ ] specs/ 中每个 Requirement 含 SHALL 或 MUST（OpenSpec archive 会强制验证这个）
- [ ] 成功标准具体可验证（不是模糊描述）
- [ ] design.md 的模块划分符合 docs/ARCHITECTURE.md 分层

> 实战经验: design.md 和 tasks.md 质量通常可靠，proposal.md 和 specs/ 最容易出问题。

### Step 2: 选择执行路径

根据 tasks.md 中的任务数量选择:

```
tasks.md 中有多少个任务？
  ├── ≤ 8 个任务（单模块、单 API、小改动）
  │   └── → 走「快速路径」: /opsx:apply 直接执行
  │
  └── > 8 个任务（多模块、新子系统、跨层改动）
      └── → 走「完整路径」: Prometheus 规划 → /start-work 执行
```

### 快速路径: /opsx:apply（≤ 8 个任务）

运行:
```
/opsx:apply
```

OpenSpec 会引导逐步完成 tasks.md 中的任务。**严格按 TDD 顺序**:
1. 写一个测试（覆盖当前任务的验收条件）
2. 运行测试，确认 **失败(RED)**
3. 写最小实现使测试通过
4. 运行测试，确认 **通过(GREEN)**
5. 重复下一个任务

### 完整路径: Prometheus + /start-work（> 8 个任务）

1. 按 Tab 键进入 Prometheus 模式
2. 告诉 Prometheus: "读取 openspec/changes/{提案名}/ 下所有文件，生成实现计划"
3. Prometheus 会读取 proposal、design、tasks、ARCHITECTURE、constitution
4. 生成 `.sisyphus/plans/{plan-name}.md`
5. 运行 `/start-work` → Atlas 分发给子代理并行执行

### Step 3: 定义契约 (if 涉及 API 变更)

前后端交互的接口，必须在代码前定义:
- Request shape (字段名 + 类型 + 校验)
- Response shape (字段名 + 类型)
- Error responses (状态码 + 错误格式)

写在 proposal.md 或 design.md 中。OpenSpec 的 specs/ 也支持 Delta Specs 格式。

### Step 4: 自检 (MANDATORY — 提交前)

检查清单:
- [ ] 所有测试通过
- [ ] 没有硬编码值（Law 3: 配置进 config/ 或 env）
- [ ] 如果改了架构 → 更新了 `docs/ARCHITECTURE.md`
- [ ] 代码符合 `docs/ARCHITECTURE.md` 的分层约束
- [ ] domain/ 没有导入 infrastructure/ 或 config/（Law 4: 核心域纯度）
- [ ] **tasks.md 所有 checkbox 已勾选** — 打开 `openspec/changes/{feature}/tasks.md`，确认每个 `- [ ]` 都变成了 `- [x]`

### Step 5: 归档

完成后运行:
```
/opsx:archive
```

OpenSpec 会自动:
1. **验证 spec 质量**（每个 Requirement 必须含 SHALL/MUST）— 不合格会拒绝归档
2. 将 Delta specs 合并到 `openspec/specs/`（source of truth）
3. 将变更目录移动到 `openspec/changes/archive/`

## 快速修复流程（2 步）

适用于: Bug 修复、配置调整、< 3 个文件的小改动。

### Step 1: 修复 + 测试

直接修复，但要:
- 写测试覆盖 bug 场景（防止回归）
- 确认原有测试不受影响

### Step 2: 自检

- [ ] 测试通过
- [ ] 没有引入新硬编码
- [ ] 没有导入 `src/domain` 以外的模块到 domain 层

## 场景速查

| 场景 | 流程 | 需要提案？ | 执行路径 | OpenSpec 命令 |
|------|------|-----------|---------|--------------|
| 新 API 端点 | 新功能 | ✅ 是 | 快速或完整(看tasks数) | `/opsx:propose` → apply/start-work → `/opsx:archive` |
| 新页面 / UI | 新功能 | ✅ 是 | 快速或完整(看tasks数) | `/opsx:propose` → apply/start-work → `/opsx:archive` |
| 修改数据库 schema | 新功能 | ✅ 是 | 快速或完整(看tasks数) | `/opsx:propose` → apply/start-work → `/opsx:archive` |
| Bug 修复 | 快速修复 | ❌ 否 | 直接修 | — |
| 改配置 / 环境变量 | 快速修复 | ❌ 否 | 直接修 | — |
| 加日志 / 改文案 | 快速修复 | ❌ 否 | 直接修 | — |
| 重构（不改行为） | 快速修复 | ❌ 否 | 直接修 | — |
```
