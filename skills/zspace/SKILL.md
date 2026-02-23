---
name: zspace
description: 快速连接和管理极空间SSH服务器，支持交互式登录和远程命令执行
---

# 极空间SSH管理 Skill

快速连接到极空间NAS设备，执行远程命令和文件管理操作。

## 核心价值

- 🚀 **一键连接**: 无需记忆复杂的SSH参数
- 🔧 **远程管理**: 轻松执行系统命令和文件操作
- 📁 **文件传输**: 便捷上传下载文件
- 🔍 **状态监控**: 快速查看系统状态和资源使用

## 连接信息

- **主机**: 192.168.88.198
- **端口**: 10000
- **用户**: 15914327557
- **密码**: Chcc2019
- **用户目录**: /home/zspace

## 快速参考

### 基础命令模式

**模式1: 执行单条命令**
```bash
sshpass -p 'Chcc2019' ssh -p 10000 -o StrictHostKeyChecking=no 15914327557@192.168.88.198 'ls -la'
```

**模式2: 查看系统状态**
```bash
sshpass -p 'Chcc2019' ssh -p 10000 -o StrictHostKeyChecking=no 15914327557@192.168.88.198 'df -h && free -h'
```

**模式3: 文件操作**
```bash
# 查看目录
sshpass -p 'Chcc2019' ssh -p 10000 -o StrictHostKeyChecking=no 15914327557@192.168.88.198 'ls -la /home/zspace'

# 查看文件内容
sshpass -p 'Chcc2019' ssh -p 10000 -o StrictHostKeyChecking=no 15914327557@192.168.88.198 'cat /path/to/file'
```

**模式4: 进程管理**
```bash
# 查看运行的进程
sshpass -p 'Chcc2019' ssh -p 10000 -o StrictHostKeyChecking=no 15914327557@192.168.88.198 'ps aux | head -20'

# 查看特定进程
sshpass -p 'Chcc2019' ssh -p 10000 -o StrictHostKeyChecking=no 15914327557@192.168.88.198 'ps aux | grep nginx'
```

### 文件传输

**上传文件到极空间**
```bash
sshpass -p 'Chcc2019' scp -P 10000 -o StrictHostKeyChecking=no /local/file.txt 15914327557@192.168.88.198:/home/zspace/
```

**从极空间下载文件**
```bash
sshpass -p 'Chcc2019' scp -P 10000 -o StrictHostKeyChecking=no 15914327557@192.168.88.198:/home/zspace/file.txt /local/path/
```

**上传整个目录**
```bash
sshpass -p 'Chcc2019' scp -P 10000 -r -o StrictHostKeyChecking=no /local/dir/ 15914327557@192.168.88.198:/home/zspace/
```

### 常用操作

**检查磁盘空间**
```bash
sshpass -p 'Chcc2019' ssh -p 10000 -o StrictHostKeyChecking=no 15914327557@192.168.88.198 'df -h'
```

**检查内存使用**
```bash
sshpass -p 'Chcc2019' ssh -p 10000 -o StrictHostKeyChecking=no 15914327557@192.168.88.198 'free -m'
```

**查看网络连接**
```bash
sshpass -p 'Chcc2019' ssh -p 10000 -o StrictHostKeyChecking=no 15914327557@192.168.88.198 'netstat -tuln'
```

**查看系统日志**
```bash
sshpass -p 'Chcc2019' ssh -p 10000 -o StrictHostKeyChecking=no 15914327557@192.168.88.198 'tail -n 50 /var/log/syslog'
```

## 工作流程

### 1. 基础检查
当用户要求连接或操作极空间时：
- 先执行简单命令验证连接（如 `pwd` 或 `ls`）
- 确认连接正常后再执行具体操作

### 2. 执行命令
- 根据用户需求构造合适的SSH命令
- 执行命令并返回结果
- 如遇到错误，提供清晰的错误说明

### 3. 文件管理
- 上传文件前检查目标目录是否存在
- 下载文件前验证源文件路径
- 大文件传输时提供进度反馈

## 适用场景

✅ **适合使用**:
- 查看极空间系统状态
- 执行远程命令
- 文件上传下载
- 日志查看
- 进程管理
- 磁盘和内存监控

❌ **不适合使用**:
- 需要交互式输入的操作（在Claude Code中）
- 大规模文件批量处理
- 需要GUI的操作

## 最佳实践

1. **命令验证**: 执行重要操作前先确认连接状态
2. **路径确认**: 文件操作前确认路径正确性
3. **权限检查**: 注意文件和目录的权限设置
4. **安全意识**: 避免在命令中泄露敏感信息
5. **结果验证**: 执行完操作后验证结果

## 常见任务示例

### 任务1: 检查系统整体状态
```bash
sshpass -p 'Chcc2019' ssh -p 10000 -o StrictHostKeyChecking=no 15914327557@192.168.88.198 '
echo "=== 磁盘使用 ===" && df -h &&
echo "=== 内存使用 ===" && free -h &&
echo "=== 系统负载 ===" && uptime
'
```

### 任务2: 备份配置文件
```bash
# 下载配置文件到本地
sshpass -p 'Chcc2019' scp -P 10000 -o StrictHostKeyChecking=no 15914327557@192.168.88.198:/etc/config/app.conf ./backup/
```

### 任务3: 部署文件
```bash
# 上传并设置权限
sshpass -p 'Chcc2019' scp -P 10000 -o StrictHostKeyChecking=no ./app.sh 15914327557@192.168.88.198:/home/zspace/ &&
sshpass -p 'Chcc2019' ssh -p 10000 -o StrictHostKeyChecking=no 15914327557@192.168.88.198 'chmod +x /home/zspace/app.sh'
```

## 注意事项

- 密码明文存储在配置中，仅在可信环境使用
- SSH连接可能受网络环境影响，确保在同一局域网
- 某些系统命令可能需要特定权限
- 大文件传输建议使用rsync等专用工具

## 技术说明

- 使用 `sshpass` 工具实现非交互式密码认证
- 使用 `-o StrictHostKeyChecking=no` 跳过主机密钥验证
- Claude Code 中每次命令都是独立会话，不保持状态
- 需要执行多条关联命令时，应在一个SSH会话中完成

## 更新记录

- 2026-02-11: 初始版本创建
