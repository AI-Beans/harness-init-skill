# Workflow Template (docs/workflow.md)

This file is a **decision tree for Agents** — not a human manual. Agents should read this when they need to decide what process to follow.

---

```markdown
# Agent 工作流决策树

本文件帮助 Agent 决定：面对一个任务时，应该走哪条流程。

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

**创建**: `openspec/changes/{feature-name}/proposal.md`

内容必须包含:
- **动机**: 为什么要做
- **范围**: 改哪些模块、影响哪些 API
- **成功标准**: 怎么算"做完了"（具体的验收条件）

复杂功能可选:
- `design.md` — 技术方案（涉及架构变更时必须写）

### Step 2: 定义契约 (if 涉及 API 变更)

前后端交互的接口，必须在代码前定义:
- Request shape (字段名 + 类型 + 校验)
- Response shape (字段名 + 类型)
- Error responses (状态码 + 错误格式)

写在 proposal.md 或 design.md 中。

### Step 3: 实现并测试

每写一个模块:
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

完成后:
```bash
mv openspec/changes/{feature-name} openspec/changes/archive/
```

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

| 场景 | 流程 | 需要提案？ |
|------|------|-----------|
| 新 API 端点 | 新功能 5 步 | ✅ 是 |
| 新页面 / UI | 新功能 5 步 | ✅ 是 |
| 修改数据库 schema | 新功能 5 步 | ✅ 是 |
| Bug 修复 | 快速修复 2 步 | ❌ 否 |
| 改配置 / 环境变量 | 快速修复 2 步 | ❌ 否 |
| 加日志 / 改文案 | 快速修复 2 步 | ❌ 否 |
| 重构（不改行为） | 快速修复 2 步 | ❌ 否 |
```
