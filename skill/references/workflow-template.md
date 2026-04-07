# Workflow Template (docs/workflow.md)

This file teaches the Agent how to use openspec/ with OpenCode commands.

---

```markdown
# 工作流指引

本项目的开发遵循规范驱动 + 多 Agent 编排的工作流。

## 新功能开发

### Step 1: 创建变更提案

在写代码之前，先定义"做什么"。

如果 OpenSpec CLI 可用:
```bash
/opsx:propose {feature-name}
```

否则手动创建:
```bash
mkdir -p openspec/changes/{feature-name}
```

写入以下文件:
- `proposal.md` — 为什么做、范围、成功标准
- `design.md` — 技术方案（可选，复杂功能才需要）
- `tasks.md` — 任务清单（可选，由 Prometheus 生成）

### Step 2: 规划

按 Tab 键进入 Prometheus（规划模式），然后说:
> "请读取 openspec/changes/{feature-name}/ 下的文件，生成实现计划"

Prometheus 会:
1. 读取 proposal.md / design.md / tasks.md
2. 读取 docs/ARCHITECTURE.md（架构约束）
3. 读取 openspec/base.md（宪法）
4. 生成 `.sisyphus/plans/{plan-name}.md`

### Step 3: 执行

```bash
/start-work
```

Atlas 会读取 Prometheus 的计划，分发给子代理逐步执行。

简单任务可以直接用:
```bash
ulw {描述}
```

### Step 4: 审查

```bash
/review-work
```

5 个并行子代理审查: 目标验证 / 代码质量 / 安全 / QA / 上下文。

### Step 5: 归档

完成后归档变更记录:

如果 OpenSpec CLI 可用:
```bash
/opsx:archive
```

否则手动:
```bash
mv openspec/changes/{feature-name} openspec/changes/archive/
```

## Bug 修复

简单 bug，跳过提案流程:
```bash
ulw 修复 {描述}
/review-work
```

## 流程选择

| 场景 | 流程 |
|------|------|
| 新功能 / 大改动 | 提案 → Plan → Atlas → 审查 → 归档 |
| Bug 修复 / 小调整 | ulw → 审查 |
| 不确定复杂度 | Tab 问 Prometheus |
```
