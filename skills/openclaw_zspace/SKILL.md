---
name: openclaw-zspace
description: 快速通过SSH隧道连接到极空间上的OpenClaw服务，支持一键建立隧道和服务管理
---

# OpenClaw@ZSpace 快速连接 Skill

快速通过 SSH 隧道连接到极空间上的 OpenClaw 服务。

## 核心价值

- 🚀 **一键连接**: 自动建立 SSH 隧道到 OpenClaw
- 🔐 **安全访问**: 通过加密 SSH 通道访问服务
- 📋 **自动配置**: 无需记忆复杂的连接参数

## 连接信息

- **极空间地址**: 192.168.88.198
- **SSH 端口**: 10000
- **用户名**: 15914327557
- **密码**: Chcc2019
- **OpenClaw 端口**: 18789
- **访问 Token**: `1948329de1375295628eca17d87de8b1cd73023d596b5de401c653716e6db248`

## 快速开始

### 方式 1：使用命令建立隧道（推荐）

**在你的本地终端执行：**

```bash
ssh -p 10000 -L 18789:localhost:18789 15914327557@192.168.88.198
```

密码：`Chcc2019`

**然后在浏览器打开：** http://localhost:18789

**输入 Token：** `1948329de1375295628eca17d87de8b1cd73023d596b5de401c653716e6db248`

---

### 方式 2：后台运行隧道

```bash
ssh -f -N -p 10000 -L 18789:localhost:18789 15914327557@192.168.88.198
```

参数说明：
- `-f`: 后台运行
- `-N`: 不执行远程命令，只做端口转发
- `-L 18789:localhost:18789`: 本地端口转发

**停止隧道：**
```bash
# 查找进程
ps aux | grep "ssh.*18789"

# 终止进程
kill <进程ID>
```

---

## 管理命令

### 检查 OpenClaw 服务状态

```bash
ssh -p 10000 15914327557@192.168.88.198 'echo "Chcc2019" | sudo -S docker ps | grep openclaw'
```

### 查看 OpenClaw 日志

```bash
ssh -p 10000 15914327557@192.168.88.198 'echo "Chcc2019" | sudo -S docker logs openclaw'
```

### 重启 OpenClaw 服务

```bash
ssh -p 10000 15914327557@192.168.88.198 'echo "Chcc2019" | sudo -S docker restart openclaw'
```

### 停止 OpenClaw 服务

```bash
ssh -p 10000 15914327557@192.168.88.198 'echo "Chcc2019" | sudo -S docker stop openclaw'
```

### 启动 OpenClaw 服务

```bash
ssh -p 10000 15914327557@192.168.88.198 'echo "Chcc2019" | sudo -S docker start openclaw'
```

---

## 故障排查

### 问题 1：SSH 连接失败

**检查网络连接：**
```bash
ping 192.168.88.198
```

**检查 SSH 服务：**
```bash
telnet 192.168.88.198 10000
```

### 问题 2：端口已被占用

**检查本地端口占用：**
```bash
# Mac/Linux
lsof -i :18789

# Windows
netstat -ano | findstr :18789
```

**使用其他本地端口：**
```bash
ssh -p 10000 -L 8080:localhost:18789 15914327557@192.168.88.198
# 然后访问 http://localhost:8080
```

### 问题 3：OpenClaw 服务未运行

**检查并启动服务：**
```bash
ssh -p 10000 15914327557@192.168.88.198 'echo "Chcc2019" | sudo -S sh -c "
docker ps -a | grep openclaw
docker start openclaw
docker logs openclaw
"'
```

---

## 高级配置

### 配置 SSH 免密登录

1. **生成 SSH 密钥（如果没有）：**
```bash
ssh-keygen -t rsa -b 4096
```

2. **复制公钥到极空间：**
```bash
ssh-copy-id -p 10000 15914327557@192.168.88.198
```

3. **测试免密登录：**
```bash
ssh -p 10000 15914327557@192.168.88.198
```

### 配置 SSH 别名

编辑 `~/.ssh/config`：

```
Host zspace
    HostName 192.168.88.198
    Port 10000
    User 15914327557
    LocalForward 18789 localhost:18789

Host zspace-openclaw
    HostName 192.168.88.198
    Port 10000
    User 15914327557
    LocalForward 18789 localhost:18789
```

**使用别名连接：**
```bash
ssh zspace-openclaw
# 然后访问 http://localhost:18789
```

---

## OpenClaw 数据位置

- **配置目录**: `/tmp/zfsv3/sata11/15914327557/data/openclaw/config`
- **工作目录**: `/tmp/zfsv3/sata11/15914327557/data/openclaw/workspace`
- **Docker 数据**: `/zspace/docker`

---

## 技术说明

### 架构

```
[本地浏览器] → http://localhost:18789
       ↓
[SSH 隧道] 加密传输
       ↓
[极空间:18789] → OpenClaw Gateway (WebSocket)
       ↓
[Docker 容器] OpenClaw 服务
```

### 性能优化记录

1. ✅ Docker 数据目录从 ZFS 迁移到 `/zspace`（非 ZFS）
2. ✅ 存储驱动从 vfs 切换到 overlay2
3. ✅ 配置国内 Docker 镜像加速器
4. ✅ 安装时间从 20+ 分钟优化到 3 分钟

### 安全说明

- OpenClaw 默认只监听 `127.0.0.1`（本地回环地址）
- 通过 SSH 隧道访问可确保连接加密和安全
- Token 用于 Gateway 认证，请妥善保管

---

## 更新记录

- **2026-02-12**: 初始版本创建，OpenClaw 成功部署到极空间
- **安装日期**: 2026-02-11 23:48 (CST)
- **OpenClaw 版本**: latest (ghcr.io/openclaw/openclaw:latest)
- **Agent 模型**: claude-opus-4-6

---

## 常见问题

**Q: 为什么不能直接通过 IP 访问？**
A: OpenClaw 默认只监听本地地址，这是为了安全考虑。推荐使用 SSH 隧道访问。

**Q: 如何更新 OpenClaw？**
A:
```bash
ssh -p 10000 15914327557@192.168.88.198 'echo "Chcc2019" | sudo -S sh -c "
docker stop openclaw
docker rm openclaw
docker pull ghcr.io/openclaw/openclaw:latest
docker run -d --name openclaw \
  -e OPENCLAW_GATEWAY_TOKEN=1948329de1375295628eca17d87de8b1cd73023d596b5de401c653716e6db248 \
  -v /tmp/zfsv3/sata11/15914327557/data/openclaw/config:/root/.openclaw \
  -v /tmp/zfsv3/sata11/15914327557/data/openclaw/workspace:/root/openclaw/workspace \
  -p 18789:18789 --restart unless-stopped \
  ghcr.io/openclaw/openclaw:latest
"'
```

**Q: 如何备份 OpenClaw 数据？**
A: 备份 `/tmp/zfsv3/sata11/15914327557/data/openclaw/` 目录即可。

**Q: Token 忘记了怎么办？**
A: Token 就是 `1948329de1375295628eca17d87de8b1cd73023d596b5de401c653716e6db248`，已保存在此文档中。

---

## 相关资源

- [OpenClaw 官方文档](https://docs.openclaw.ai/)
- [OpenClaw GitHub](https://github.com/openclaw/openclaw)
- [Docker 官方文档](https://docs.docker.com/)
