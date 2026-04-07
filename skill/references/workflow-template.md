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

## 新功能流程（5 步闭环）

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

### Step 2: 定义契约 (if 涉及 API 变更)

前后端交互的接口，必须在代码前定义:
- Request shape (字段名 + 类型 + 校验)
- Response shape (字段名 + 类型)
- Error responses (状态码 + 错误格式)

写在 proposal.md 或 design.md 中。OpenSpec 的 specs/ 也支持 Delta Specs 格式。

### Step 3: 实现并测试

运行:
```
/opsx:apply
```

OpenSpec 会引导逐步完成 tasks.md 中的任务。每写一个模块:
1. 先写测试（Constitution Article II）
2. 再写实现
3. 确认测试通过

### Step 4: 自检 (MANDATORY — 提交前)

检查清单:
- [ ] 所有测试通过
- [ ] 没有硬编码值（Law 3: 配置进 config/ 或 env）
- [ ] 如果改了架构 → 更新了 `docs/ARCHITECTURE.md`
- [ ] 代码符合 `docs/ARCHITECTURE.md` 的分层约束

### Step 5: 归档

完成后运行:
```
/opsx:archive
```

OpenSpec 会自动:
1. 将 Delta specs 合并到 `openspec/specs/`（source of truth）
2. 将变更目录移动到 `openspec/changes/archive/`

## 快速修复流程（2 步）

适用于: Bug 修复、配置调整、< 3 个文件的小改动。

### Step 1: 修复 + 测试

直接修复，但要:
- 写测试覆盖 bug 场景（防止回归）
- 确认原有测试不受影响

### Step 2: 自检

- [ ] 测试通过
- [ ] 没有引入新硬编码

## 场景速查

| 场景 | 流程 | 需要提案？ | OpenSpec 命令 |
|------|------|-----------|--------------|
| 新 API 端点 | 新功能 5 步 | ✅ 是 | `/opsx:propose` → `/opsx:apply` → `/opsx:archive` |
| 新页面 / UI | 新功能 5 步 | ✅ 是 | `/opsx:propose` → `/opsx:apply` → `/opsx:archive` |
| 修改数据库 schema | 新功能 5 步 | ✅ 是 | `/opsx:propose` → `/opsx:apply` → `/opsx:archive` |
| Bug 修复 | 快速修复 2 步 | ❌ 否 | — |
| 改配置 / 环境变量 | 快速修复 2 步 | ❌ 否 | — |
| 加日志 / 改文案 | 快速修复 2 步 | ❌ 否 | — |
| 重构（不改行为） | 快速修复 2 步 | ❌ 否 | — |
```
