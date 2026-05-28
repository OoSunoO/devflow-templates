# devflow-templates 模板目录

## 语言模板

| 目录 | 说明 |
|------|------|
| `javascript/full/` | JS/TS 完整项目模板 |
| `javascript/core/` | JS/TS 工具/库模板 |
| `javascript/nextjs/` | Next.js 全栈 Web 模板 |
| `python/full/` | Python 完整项目模板 |
| `python/core/` | Python 工具/库模板 |
| `python/fastapi/` | FastAPI Web 服务模板 |
| `go/full/` | Go 完整项目模板 |
| `go/core/` | Go 工具/库模板 |
| `go/gin/` | Gin Web 框架模板 |
| `java/full/` | Java 完整项目模板 |
| `java/core/` | Java 工具/库模板 |
| `java/spring-boot/` | Spring Boot 3 Web 服务模板 |
| `rust/core/` | Rust 工具/库模板 |
| `rust/full/` | Rust 完整项目模板 |
| `rust/axum/` | Rust Axum Web 框架模板 |

## 共享配置

| 文件 / 目录 | 说明 |
|-------------|------|
| `_shared/.editorconfig` | 跨编辑器统一配置 |
| `_shared/.githooks/commit-msg` | commit 格式校验 hook |
| `_shared/.pre-commit-config.yaml` | pre-commit 框架配置 |
| `_shared/docs/adr/` | 架构决策记录模板 |
| `_shared/docs/README.md` | 项目 README 模板 |
| `_shared/docs/CONTRIBUTING.md` | 贡献指南模板 |
| `_shared/docs/LICENSE` | MIT 许可证模板 |
| `_shared/env/.env.example` | 环境变量示例 |
| `_shared/docker/docker-compose.yml` | PostgreSQL + Redis 编排 |
| `_shared/docker/.dockerignore` | 通用 Docker 忽略规则 |
| `_shared/docker/.devcontainer/devcontainer.json` | Dev Container 配置 |
| `_shared/security/.github/workflows/codeql.yml` | CodeQL 静态分析 |
| `_shared/security/.github/workflows/dependency-review.yml` | 依赖变更审查 |
| `_shared/security/.github/workflows/secret-scanning.yml` | 密钥扫描 (TruffleHog) |
| `_shared/release/.github/workflows/release.yml` | GitHub Release + changelog |
| `_shared/release/.github/workflows/docker-publish.yml` | Docker 镜像发布 (ghcr.io) |

## 语言专属配置（自动随语言选择复制）

| 语言 | 文件 | 用途 |
|------|------|------|
| JavaScript | `vitest.config.ts` | 测试运行器配置 |
| JavaScript | `.commitlintrc.json` | 提交信息规范校验 |
| Python | `pytest.ini` | 测试发现规则与标记 |
| Go | `.golangci.yml` | 静态检查配置 |
| Java | `junit-platform.properties` | JUnit 5 并行/显示配置 |
| Rust | `rustfmt.toml` | 代码格式化规则 |
| Rust | `clippy.toml` | Clippy lint 规则 |
