# devflow-templates

通用开发工作流模板与 CLI 工具。一键初始化项目骨架、质量门禁和 CI/CD。

## 快速开始

```bash
curl -sfL https://raw.githubusercontent.com/oosunoo/devflow-templates/main/cli/install.sh | bash
devflow init
```

## 支持的语言

| 语言 | Full | Core | Experiment |
|------|------|------|------------|
| JavaScript/TypeScript | ✅ | ✅ | ✅ |
| Python | ✅ | ✅ | ✅ |
| Go | ✅ | ✅ | ✅ |
| Java | ✅ | ✅ | ✅ |

## 项目类型

| Profile | 适用场景 | 启用的门禁 |
|---------|---------|-----------|
| full | 用户端应用、核心服务 | format → lint → type-check → test → build → e2e → security |
| core | CLI 工具、内部库 | format → lint → test → build |
| experiment | 快速原型、验证 | git + commit-msg 仅 |

## 架构

```
devflow init → 交互式向导 → 按 profile/language 复制模板
                          → 安装 git hooks
                          → 生成 .devflow.yml

devflow check → 检查门禁就位情况 + 工具版本

devflow update → 重新生成 CI/hooks（不覆盖已有配置）
```

## 多 Agent 协同

devflow 生成的每个项目内置三层质量防线：

1. **本地** — pre-commit hook + commit-msg hook
2. **CI** — GitHub Actions（自动运行所有门禁）
3. **审计** — Hermes Agent（通过 MCP 协议审架构/设计）
