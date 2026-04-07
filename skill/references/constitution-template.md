# Constitution Template (docs/constitution.md)

Replace `{PROJECT_NAME}` with actual project name. User may customize articles.

This file is the **project constitution** — read by the Agent via Mandatory Gates in AGENTS.md.
It is NOT part of OpenSpec's directory structure. OpenSpec manages specs/changes; this manages behavior.

---

```markdown
# {PROJECT_NAME} — 项目宪法

> Agent: 在开始任何实现任务前，逐条检查以下 Article。每条都是硬约束，不是建议。

## Article I: 先库后用
每个功能必须先作为独立模块存在，不直接写在应用代码中。
- **自检**: 你写的新代码是否直接塞进了路由/页面？如果是，先提取为独立函数/模块。

## Article II: 测试先行（TDD 顺序）
先写失败测试，再写实现代码。（不可协商）
- **自检**: 你是否在写实现代码之前，先写了一个运行会失败的测试？如果没有，停下来先写测试，运行确认 RED，再写实现。
- **顺序**: 写测试 → 运行确认失败(RED) → 写最小实现 → 运行确认通过(GREEN) → 重构。不允许测试和实现同时生成。

## Article III: 简单性
禁止过度设计。最多 3 层抽象。
- **自检**: 你的调用链是否超过 3 层？如果是，简化它。

## Article IV: 反包装
直接使用框架特性，不包装。
- **自检**: 你是否在写一个只调用框架 API 的 wrapper？如果是，删掉它，直接用框架。

## Article V: 集成优先
优先真实环境测试，不用 mock。
- **自检**: 你的测试是否全部用 mock？如果是，至少写一个集成测试验证真实路径。

## Article VI: 仓库即真相
所有知识编码到仓库内。Agent 看不到的东西不存在。
- **自检**: 你是否在 commit message 或注释里写了"参考了某文档"？如果是，把那个文档放进 docs/references/。
```

## Customization Guide

Users may add/remove articles. Common additions:

- **Article VII: Language Consistency** — 统一使用一种语言写代码和文档
- **Article VIII: No AI Slop** — 禁止 AI 生成代码的典型坏味道（冗余注释、过度抽象）
- **Article IX: Performance Budget** — API 响应 < 200ms, 页面加载 < 1s
