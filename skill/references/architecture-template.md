# Architecture Template (docs/ARCHITECTURE.md)

Replace `{placeholders}` with actual values.

---

```markdown
# {PROJECT_NAME} — 系统架构

## 分层架构

```
┌─────────────────────────────────┐
│        presentation/            │
│      (API routes, UI)           │
├─────────────────────────────────┤
│          domain/                │
│    (Business logic, entities)   │
├─────────────────────────────────┤
│      infrastructure/            │
│  (DB, external services, IO)    │
├─────────────────────────────────┤
│          config/                │
│   (Settings, env variables)     │
└─────────────────────────────────┘
```

## 目录结构

```
src/
├── domain/          # 纯业务逻辑（Law 4: 无外部依赖）
├── infrastructure/  # IO、外部服务适配器
└── config/          # 配置加载
tests/
├── unit/            # 单元测试
└── integration/     # 集成测试
```

## Laws 详细说明

### Law 1: src/ vs .harness/ 隔离
- .harness/ 包含验证脚本，不是源码的一部分
- src/ 代码不得导入 .harness/

### Law 2: Agent 写代码，人定方向
- 所有生产代码由 AI Agent 编写
- 人类负责：产品决策、验收标准、架构方向

### Law 3: 配置管理
- 所有配置通过 env 变量或 config/ 目录管理
- 禁止硬编码凭证、魔法数字

### Law 4: 核心域纯度
- domain/ 不得导入 infrastructure/ 或 config/
- domain/ 只包含纯逻辑、类型定义

## 技术栈

| 层 | 技术 |
|---|---|
| 语言 | {LANGUAGE} |
| 框架 | {FRAMEWORK} |
| 测试 | {TEST_FRAMEWORK} |
| Lint | {LINTER} |
| 包管理 | {PACKAGE_MANAGER} |
```
