---
name: kimi-openclaw
description: 使用 Kimi K2.5 API 配置和运行 OpenClaw，支持 Docker 和本地两种部署方式。提供超高性价比的 AI 代理服务。
---

# Kimi + OpenClaw 使用指南

使用 Kimi K2.5 API 配置和运行 OpenClaw，支持 Docker 和本地两种部署方式。

## 核心价值

- 💰 **超高性价比**: Kimi K2.5 价格是 Claude 的 1/8 到 1/50
- 🚀 **强大性能**: K2.5 采用 MoE 架构，1T 参数，性能接近 Claude
- 🌍 **本地化**: 支持中文，国内访问更快
- 🔧 **完全兼容**: 与 OpenClaw 无缝集成

## 认证方式

**Kimi K2.5 使用 API Key 认证**（不是 OAuth）

- 在 [Moonshot 控制台](https://platform.moonshot.cn/console/api-keys) 获取 API key
- 格式：`sk-xxxxxxxxxxxxxxxxxxxxxx`
- 认证方式：Bearer Token

## 快速参考

### 获取 API Key

1. 访问 https://platform.moonshot.cn/console/api-keys
2. 注册/登录账号（支持手机号）
3. 创建新的 API key
4. **立即复制**（只显示一次）
5. 保存到密码管理器

### 定价信息（2026年）

| 模型 | 输入价格 | 输出价格 | 上下文 |
|------|---------|---------|--------|
| kimi-k2.5 | ¥0.006/1K tokens | ¥0.024/1K tokens | 256K |
| kimi-k2-turbo | ¥0.003/1K tokens | ¥0.012/1K tokens | 256K |
| kimi-k2-thinking | ¥0.012/1K tokens | ¥0.048/1K tokens | 256K |

**对比 Claude Opus 4.6**: 价格仅为 1/8 到 1/50

## 使用场景

### 场景 1: Docker 部署（极空间/NAS）

适用于想要 24/7 运行 OpenClaw 的用户。

#### 环境变量配置

```bash
MOONSHOT_API_KEY=sk-your-api-key-here
OPENCLAW_GATEWAY_TOKEN=your-gateway-token
```

#### 完整 Docker 命令

```bash
docker run -d \
  --name openclaw \
  -p 18789:18789 \
  -e MOONSHOT_API_KEY=sk-your-api-key \
  -e OPENCLAW_GATEWAY_TOKEN=your-token \
  -e OPENCLAW_PRIMARY_MODEL=moonshot/kimi-k2.5 \
  -v /path/to/data:/home/node/.openclaw \
  ghcr.io/openclaw/openclaw:latest
```

#### 极空间 Docker 管理界面配置

1. 容器名称：`openclaw`
2. 镜像：`ghcr.io/openclaw/openclaw:latest`
3. 端口映射：`18789:18789`
4. 环境变量：
   - `MOONSHOT_API_KEY` = 你的 Kimi API key
   - `OPENCLAW_GATEWAY_TOKEN` = 你的网关 token
   - `OPENCLAW_PRIMARY_MODEL` = `moonshot/kimi-k2.5`
5. 卷挂载（可选）：
   - 主机：`/home/zspace/.openclaw`
   - 容器：`/home/node/.openclaw`

#### 重启容器

```bash
# 通过 SSH 连接到极空间
sshpass -p 'Chcc2019' ssh -p 10000 -o StrictHostKeyChecking=no 15914327557@192.168.88.198

# 重启容器
echo Chcc2019 | sudo -S docker restart openclaw

# 查看日志
echo Chcc2019 | sudo -S docker logs -f openclaw
```

### 场景 2: Mac 本地运行

适用于本地开发和个人使用。

#### 安装 OpenClaw

```bash
# 使用 npm
npm install -g openclaw

# 或使用 homebrew
brew install openclaw
```

#### 配置 Kimi API

**方法 1: 使用命令行配置（推荐）**

```bash
openclaw onboard --auth-choice moonshot-api-key
```

按提示输入你的 Kimi API key。

**方法 2: 手动配置环境变量**

在 `~/.zshrc` 或 `~/.bashrc` 中添加：

```bash
export MOONSHOT_API_KEY=sk-your-api-key
export OPENCLAW_PRIMARY_MODEL=moonshot/kimi-k2.5
```

然后重新加载：

```bash
source ~/.zshrc  # 或 source ~/.bashrc
```

**方法 3: 手动编辑配置文件**

创建/编辑 `~/.openclaw/.env` 文件：

```env
MOONSHOT_API_KEY=sk-your-api-key
OPENCLAW_PRIMARY_MODEL=moonshot/kimi-k2.5
```

#### 启动 OpenClaw

```bash
# 启动服务
openclaw start

# 在浏览器中访问
open http://localhost:18789
```

#### 检查状态

```bash
# 查看运行状态
openclaw status

# 查看日志
openclaw logs

# 查看模型配置
openclaw models status
```

## 可用模型

### Kimi K2 系列

| 模型 ID | 说明 | 特点 |
|---------|------|------|
| `moonshot/kimi-k2.5` | 最新版本（推荐） | 平衡性能和成本 |
| `moonshot/kimi-k2-turbo` | 快速版本 | 响应更快，价格更低 |
| `moonshot/kimi-k2-thinking` | 推理增强 | 适合复杂任务 |
| `moonshot/kimi-k2-thinking-turbo` | 快速推理 | 推理+速度 |

### 切换模型

```bash
# 临时切换
openclaw chat --model moonshot/kimi-k2-turbo

# 永久设置
export OPENCLAW_PRIMARY_MODEL=moonshot/kimi-k2-turbo
```

## 常见任务

### 任务 1: 验证 Kimi API 连接

```bash
# Docker
docker exec openclaw node -e "
  fetch('https://api.moonshot.cn/v1/models', {
    headers: {'Authorization': 'Bearer sk-your-api-key'}
  }).then(r => r.json()).then(console.log)
"

# Mac 本地
curl https://api.moonshot.cn/v1/models \
  -H "Authorization: Bearer $MOONSHOT_API_KEY"
```

### 任务 2: 查看 OpenClaw 日志

```bash
# Docker（通过极空间 SSH）
echo Chcc2019 | sudo -S docker logs --tail 50 openclaw

# Mac 本地
openclaw logs --tail 50
```

### 任务 3: 更新 API Key

**Docker 方式：**

```bash
# 停止容器
docker stop openclaw

# 更新环境变量（在 Docker 管理界面或重新创建容器）
docker start openclaw
```

**Mac 本地方式：**

```bash
# 方法 1: 重新运行 onboard
openclaw onboard --auth-choice moonshot-api-key

# 方法 2: 编辑环境变量
echo 'export MOONSHOT_API_KEY=sk-new-api-key' >> ~/.zshrc
source ~/.zshrc
```

### 任务 4: 测试对话

```bash
# Mac 本地
openclaw chat "你好，请介绍一下你自己"

# 或通过浏览器访问
# Docker: http://remote-access-18789.zconnect.cn
# Mac: http://localhost:18789
```

## 故障排查

### 问题 1: 502 Bad Gateway

**可能原因：**
- API key 未配置或配置错误
- 网络无法访问 Moonshot API
- 容器内服务未启动

**解决方法：**

```bash
# 1. 检查环境变量
docker exec openclaw env | grep MOONSHOT

# 2. 检查日志
docker logs openclaw --tail 100

# 3. 测试 API 连接
docker exec openclaw wget -O- --header="Authorization: Bearer sk-your-key" \
  https://api.moonshot.cn/v1/models
```

### 问题 2: Authentication Failed

**可能原因：**
- API key 无效或过期
- API key 没有权限
- 账户余额不足

**解决方法：**

```bash
# 1. 验证 API key
curl -H "Authorization: Bearer sk-your-key" \
  https://api.moonshot.cn/v1/models

# 2. 检查账户余额
# 登录 https://platform.moonshot.cn/console

# 3. 重新生成 API key
# 在控制台创建新的 key
```

### 问题 3: Model Not Found

**可能原因：**
- 模型 ID 写错
- 使用了不存在的模型

**解决方法：**

```bash
# 查看可用模型列表
curl -H "Authorization: Bearer $MOONSHOT_API_KEY" \
  https://api.moonshot.cn/v1/models

# 使用正确的模型 ID
export OPENCLAW_PRIMARY_MODEL=moonshot/kimi-k2.5
```

## API 端点

### 国内端点（推荐）

```
https://api.moonshot.cn/v1
```

### 国际端点

```
https://api.moonshot.ai/v1
```

### 配置端点

```bash
# 环境变量
export MOONSHOT_BASE_URL=https://api.moonshot.cn/v1

# 或在 .env 文件中
MOONSHOT_BASE_URL=https://api.moonshot.cn/v1
```

## 性能对比（2026年数据）

| 模型 | 价格（输入） | 上下文 | 性能评分 |
|------|------------|--------|---------|
| Kimi K2.5 | $0.60/M tokens | 256K | 85/100 |
| Claude Opus 4.6 | $15/M tokens | 200K | 95/100 |
| Claude Sonnet 4.5 | $3/M tokens | 200K | 90/100 |
| GPT-4 Turbo | $10/M tokens | 128K | 88/100 |

**结论**: Kimi K2.5 提供最佳性价比，适合大规模使用。

## 最佳实践

1. **API Key 安全**
   - 不要在代码中硬编码 API key
   - 使用环境变量或密钥管理工具
   - 定期轮换 API key

2. **成本优化**
   - 使用 turbo 版本处理简单任务
   - 启用缓存减少重复请求
   - 监控使用量

3. **性能优化**
   - 使用国内端点（api.moonshot.cn）
   - 合理设置超时时间
   - 启用流式输出

4. **监控和日志**
   - 定期检查日志
   - 设置告警通知
   - 监控 API 使用量和费用

## 参考资源

- [Kimi API 官方文档](https://platform.moonshot.cn/docs)
- [OpenClaw 官方文档](https://docs.openclaw.ai)
- [Moonshot API 控制台](https://platform.moonshot.cn/console)
- [OpenClaw GitHub](https://github.com/openclaw/openclaw)

## 更新记录

- 2026-02-12: 初始版本创建
  - 支持 Docker 和 Mac 部署
  - 添加 Kimi K2.5 配置说明
  - 包含常见问题排查

## 相关链接

- [Kimi K2.5 API 认证文档](https://apidog.com/blog/kimi-k2-5-api/)
- [OpenRouter Kimi K2.5](https://openrouter.ai/moonshotai/kimi-k2.5)
- [Kimi Code CLI](https://github.com/MoonshotAI/kimi-cli)
