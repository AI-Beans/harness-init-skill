# Constitution Template (openspec/base.md)

Replace `{PROJECT_NAME}` with actual project name. User may customize articles.

---

```markdown
# {PROJECT_NAME} — 项目宪法

## Article I: 先库后用
每个功能必须先作为独立模块存在，不直接写在应用代码中。

## Article II: 测试先行
没有测试就不写代码。（不可协商）

## Article III: 简单性
禁止过度设计。最多 3 层抽象。

## Article IV: 反包装
直接使用框架特性，不包装。

## Article V: 集成优先
优先真实环境测试，不用 mock。

## Article VI: 仓库即真相
所有知识编码到仓库内。Agent 看不到的东西不存在。
```

## Customization Guide

Users may add/remove articles. Common additions:

- **Article VII: Language Consistency** — 统一使用一种语言写代码和文档
- **Article VIII: No AI Slop** — 禁止 AI 生成代码的典型坏味道（冗余注释、过度抽象）
- **Article IX: Performance Budget** — API 响应 < 200ms, 页面加载 < 1s
