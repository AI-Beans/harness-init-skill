# Core Beliefs Template (docs/core-beliefs.md)

---

```markdown
# Core Beliefs — {PROJECT_NAME}

## 1. Autonomy First
每个组件必须能独立运行。如果需要人工干预才能完成，说明系统设计有缺陷。

## 2. Verify Before Create
- 代码必须通过所有验证门才能提交
- 测试在实现之前编写（TDD 思维）
- Lint 和类型检查不可协商

## 3. Fail Fast, Recover Faster
当出错时：
1. 立即检测
2. 记录失败上下文
3. 尝试自动恢复
4. 仅在不可恢复时上报

## 4. Everything is Trackable
- 每个操作记录在 `docs/progress.md`
- 每个功能追踪在 `openspec/changes/`
- 没有未标记的变更，没有静默失败

## 5. Incremental Evolution
- 大目标分解为原子任务
- 每个任务独立可验证
- 成功 = 所有原子任务完成

## 6. Zero Tolerance for Code Pollution
- 禁止 `any` 类型
- 禁止注释掉的代码
- 禁止没有 issue 追踪的 TODO
- 严格的格式标准
```
