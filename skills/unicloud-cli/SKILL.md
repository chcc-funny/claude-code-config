---
name: unicloud-cli
description: 用于 uniCloud 项目管理的 CLI 工具封装。主要用于上传云函数、上传数据库 Schema、下载资源以及初始化服务空间等操作。当用户需要部署 uniCloud 代码、同步数据库结构或管理云空间时使用此 Skill。
---

# UniCloud CLI Skill

## 概览

此 Skill 封装了 uniCloud 的命令行工具操作，基于 HBuilderX/uni-app 的 CLI 接口，帮助用户快速完成云开发资源的上传和管理。

**核心功能：**
1. **上传云函数** (`uploadFunctions`): 将本地云函数部署到云端。
2. **上传 Schema** (`uploadSchema`): 同步数据库 Schema 定义到云端。
3. **上传公共模块** (`uploadCommonModules`): 部署公共依赖模块。
4. **下载资源**: 从云端拉取函数或 Schema。

## 使用指南

### 1. 环境准备

确保项目根目录下包含 uniCloud CLI 的配置文件或已正确安装相关依赖（如 `@dcloudio/uni-cli-shared` 或 HBuilderX CLI 插件）。

### 2. 执行命令

此 Skill 提供了一个封装好的 Node.js 脚本 `scripts/run_cli.js` 来执行具体操作。

#### 上传云函数

```bash
node scripts/run_cli.js uploadFn --name <functionName>
```

- 如果不指定 `--name`，默认上传所有云函数。

#### 上传数据库 Schema

```bash
node scripts/run_cli.js uploadSchema
```

#### 上传公共模块

```bash
node scripts/run_cli.js uploadCommon --name <moduleName>
```

#### 初始化/绑定空间

```bash
node scripts/run_cli.js init --spaceId <spaceId> --provider <provider>
```

## 常见问题

- **认证失败**：请检查 `manifest.json` 或 CLI 配置文件中的 AppID 和 Token 是否有效。
- **路径错误**：脚本默认在项目根目录执行，请确保当前工作目录正确。
