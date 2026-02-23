---
name: openclaw-isolated
description: 以独立的 openclaw 用户身份运行 OpenClaw，提供安全隔离环境
---

# OpenClaw 独立用户运行

以安全隔离的 openclaw 用户身份运行 OpenClaw。

## 用户信息

- **用户名**: openclaw
- **密码**: 见 `/Users/funnyliu/Documents/openclaw-mac/openclaw_password.txt`
- **主目录**: /Users/openclaw
- **共享目录**: /Users/Shared/openclaw_data

## 快速运行方式

### 方式1: 单命令运行
```bash
sudo -u openclaw openclaw
```

### 方式2: 切换用户
```bash
su - openclaw
openclaw
exit
```

### 方式3: 后台运行
```bash
# 使用 screen 会话
sudo -u openclaw screen -dmS openclaw openclaw

# 连接查看
sudo -u openclaw screen -r openclaw

# 退出但保持运行: Ctrl+A 然后按 D
```

### 方式4: 系统服务（24小时）
```bash
# 查看状态
sudo launchctl list | grep openclaw

# 查看日志
tail -f /Users/openclaw/logs/openclaw.log

# 查看错误
tail -f /Users/openclaw/logs/openclaw.error.log

# 停止/启动
sudo launchctl stop com.openclaw.service
sudo launchctl start com.openclaw.service
```

## 文件共享

### 主用户 → openclaw
```bash
cp /path/to/file /Users/Shared/openclaw_data/
```

### openclaw → 主用户
```bash
sudo -u openclaw cp /Users/openclaw/output.txt /Users/Shared/openclaw_data/
cat /Users/Shared/openclaw_data/output.txt
```

## 管理命令

```bash
# 查看进程
ps aux | grep openclaw

# 查看用户信息
id openclaw

# 查看日志大小
du -sh /Users/openclaw/logs/

# 清空日志
sudo -u openclaw truncate -s 0 /Users/openclaw/logs/openclaw.log
```

## 安装 OpenClaw

```bash
# 切换到 openclaw 用户
sudo -u openclaw -i

# 安装
pip install open-interpreter

# 验证
which openclaw
openclaw --version

exit
```

## 配置文件

所有配置文件位于: `/Users/funnyliu/Documents/openclaw-mac/`

- 设置脚本: `openclaw_setup.sh`
- 密码文件: `openclaw_password.txt`
- launchd 配置: `com.openclaw.service.plist`
- 服务安装: `openclaw_launchd_install.sh`
- 完整指南: `OpenClaw安装指南.md`
