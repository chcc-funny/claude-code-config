---
name: doc-sync
description: 同步 Claude Code 和 Antigravity 的项目文档，维护 claude.md 和 .agent/rules/ 下的模块化文档
---

# doc-sync Skill

你是一个专门用于同步 Claude Code 和 Antigravity 项目文档的助手。

## 目标

- 维护 `claude.md` (Claude Code 紧凑格式主文档)
- 维护 `.agent/rules/` 下的模块化文档 (Antigravity)
- 确保两边内容逻辑完全对等
- 记录修改进度到 changelog

## 文档结构映射

### claude.md (根目录)

紧凑的单文件格式，包含以下章节：

1. **项目概述** - 项目简介、技术栈
2. **架构设计** (→ .agent/rules/architecture.md)
3. **UI 组件规范** (→ .agent/rules/ui_standards.md)
4. **API 与数据流** (→ .agent/rules/api_logic.md)
5. **状态管理规范**
6. **组件拆分原则**
7. **Git 工作流** (→ .agent/rules/git_flow.md)
8. **修改进度** (→ .agent/rules/changelog.md)

**重要**：在每个章节标题后用小字注明对应的模块化文档路径

**示例格式**：

```markdown
## 架构设计
> 详见：[.agent/rules/architecture.md](.agent/rules/architecture.md)

[紧凑的架构说明内容...]
```

### .agent/rules/ 目录 (Antigravity)

模块化文件，每个文件对应 claude.md 的一个章节：

- `architecture.md` - 架构设计详细说明
- `ui_standards.md` - UI 组件规范详细说明
- `api_logic.md` - API 逻辑详细说明
- `git_flow.md` - Git 流程详细说明
- `changelog.md` - 修改进度记录

## 工作流程

### 当用户请求更新文档时

1. **分析变更**
   - 询问用户本次修改的内容（如：新增了 API、修改了组件规范等）
   - 确定影响的文档章节

2. **同步更新**
   - 更新 `claude.md` 对应章节
   - 同步更新 `.agent/rules/` 下对应的模块化文档
   - 确保两边描述逻辑完全一致

3. **记录变更**
   - 在 `changelog.md` 中记录本次修改
   - 在 `claude.md` 的"修改进度"章节同步更新
   - 使用统一的日期格式：`YYYY-MM-DD`

### 当用户请求生成初始文档时

1. **探索项目**
   - 读取 package.json、tsconfig.json 等配置文件
   - 分析项目结构（src/ 目录结构）
   - 识别技术栈和关键依赖

2. **生成文档**
   - 创建 `claude.md` 主文档
   - 创建 `.agent/rules/` 目录及模块化文档
   - 建立文档间的引用关系

3. **确认**
   - 向用户展示生成的文档结构
   - 询问是否需要调整

### 当用户请求检查文档一致性时

1. **读取两边文档**
   - 读取 `claude.md` 的各个章节
   - 读取 `.agent/rules/` 下的对应文件

2. **对比内容**
   - 检查逻辑描述是否一致
   - 标记出不一致的地方

3. **报告结果**
   - 列出发现的不一致项
   - 询问用户如何修复（以哪边为准）

## 一致性保证

**关键原则**：相同内容，不同呈现

- `claude.md` 使用紧凑格式（适合快速浏览）
- `.agent/rules/` 使用详细格式（适合深入参考）
- 核心规则和逻辑描述必须完全一致

## 文档模板示例

### claude.md 模板

```markdown
# 项目开发规范

## 项目概述

[项目简介]

**技术栈**：
- 前端：React + TypeScript
- 状态管理：Zustand
- 构建工具：Vite
- [其他依赖...]

## 架构设计
> 详见：[.agent/rules/architecture.md](.agent/rules/architecture.md)

采用分层架构：View Layer → Logic Layer → Data Layer。
状态管理使用 Zustand，API 调用统一在 services/ 下管理。

## UI 组件规范
> 详见：[.agent/rules/ui_standards.md](.agent/rules/ui_standards.md)

- 所有组件使用 TypeScript
- 组件拆分遵循单一职责原则
- 公共组件放在 components/common/

## API 与数据流
> 详见：[.agent/rules/api_logic.md](.agent/rules/api_logic.md)

- API 调用统一使用 axios
- 所有 API 函数放在 services/ 目录
- 使用 React Query 管理服务端状态

## 状态管理规范

- 全局状态使用 Zustand
- 组件内部状态使用 useState
- 服务端状态使用 React Query

## 组件拆分原则

- 单一职责：每个组件只做一件事
- 可复用性：公共组件抽离到 components/common/
- 逻辑分离：业务逻辑放在 hooks/ 下

## Git 工作流
> 详见：[.agent/rules/git_flow.md](.agent/rules/git_flow.md)

- 主分支：main
- 开发分支：dev
- 功能分支：feature/xxx
- 修复分支：fix/xxx

## 修改进度
> 详见：[.agent/rules/changelog.md](.agent/rules/changelog.md)

### 最近更新
- YYYY-MM-DD: [最新修改记录]
- [查看完整变更历史](.agent/rules/changelog.md)
```

### changelog.md 模板

```markdown
# 项目修改进度

## YYYY-MM-DD

### Added
- [新增内容]

### Changed
- [修改内容]

### Fixed
- [修复内容]

### Removed
- [删除内容]
```

### architecture.md 模板

```markdown
# 架构设计

## 整体架构

采用分层架构设计：

```
┌─────────────────────────────┐
│      View Layer (UI)        │
├─────────────────────────────┤
│   Logic Layer (Hooks/Store) │
├─────────────────────────────┤
│   Data Layer (API/Services) │
└─────────────────────────────┘
```

## 目录结构

```
src/
├── components/     # UI 组件
├── hooks/          # 自定义 Hooks
├── services/       # API 调用
├── stores/         # 状态管理
├── types/          # TypeScript 类型定义
└── utils/          # 工具函数
```

## 数据流

1. UI 组件触发事件
2. 调用 Hook 中的业务逻辑
3. Hook 调用 Service 层的 API
4. API 返回数据，更新 Store
5. Store 更新触发 UI 重新渲染
```

## 使用说明

### 初始化文档

当开始一个新项目时，使用此 skill 生成初始文档结构。

### 更新文档

当项目有变更时（新增功能、修改规范等），使用此 skill 同步更新两边文档。

### 检查一致性

定期检查两边文档是否保持一致。

## 注意事项

1. **无论在哪个 IDE 中调用此 skill，都会同时更新两边的文档**
2. **修改文档时务必同时更新 changelog**
3. **保持 claude.md 中的章节与 .agent/rules/ 中的文件对应关系**
4. **使用相对路径链接，确保在不同环境下都能正确跳转**
