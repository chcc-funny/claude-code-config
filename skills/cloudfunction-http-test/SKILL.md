---
name: cloudfunction-http-test
description: 使用curl直接测试云函数HTTP API，跳过前端交互，快速验证后端逻辑和参数处理
---

# 云函数HTTP测试 Skill

使用curl命令直接测试云函数API，绕过前端UI，快速验证后端逻辑。

## 核心价值

- ⚡ **快速验证**: 几秒内完成测试，无需UI交互
- 🔁 **可重复执行**: 保存为脚本随时运行
- 🎯 **精确控制**: 完全控制每个参数的值
- 🔍 **透明调试**: 直接查看HTTP请求/响应
- 🤖 **易于自动化**: 可集成到CI/CD流程

## 何时使用此Skill

此skill应在以下场景触发：
- 云函数部署后需要快速验证是否生效
- 调试后端逻辑（参数处理、数据库查询等）
- 定位问题是前端还是后端引起
- 批量测试多种参数组合和边界情况
- 验证错误处理逻辑
- 需要测试云函数接口但不想打开浏览器

## 快速参考

### 基础测试模式

**模式1: 无需认证的云函数测试**
```bash
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"getUserInfo","userId":"123"}'
```

**模式2: 需要token认证的云函数测试**
```bash
TOKEN="your-token-here"
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"action":"updateUser","userId":"123","name":"张三"}'
```

**模式3: 测试多个参数组合**
```bash
# 测试边界情况
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"search","keyword":"","pageSize":0}'

# 测试正常情况
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"search","keyword":"测试","pageSize":10}'
```

**模式4: 从浏览器获取token**
```bash
# 1. 在浏览器开发者工具控制台执行：
# localStorage.getItem('uniIdToken')

# 2. 复制token后使用：
TOKEN="从localStorage获取的token"
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $TOKEN" \
  -d '{"action":"getMyData"}'
```

### 常用调试技巧

**查看完整HTTP响应头**
```bash
curl -i -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"test"}'
```

**保存响应到文件**
```bash
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"getLargeData"}' \
  -o response.json
```

**格式化JSON响应**
```bash
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"test"}' | jq .
```

## 工作流程

### 1. 准备阶段
- 确认云函数已部署并获取URL化地址
- 如需认证，从浏览器localStorage获取token
- 准备测试数据和参数

### 2. 执行测试
- 构造curl命令
- 执行并观察响应
- 根据需要调整参数重新测试

### 3. 问题定位
- 检查HTTP状态码（200, 400, 401, 500等）
- 查看错误信息
- 验证返回数据格式
- 对比预期结果

## 参考文档

- **basic_usage.md** - 基础用法和入门指南
- **advanced_testing.md** - 高级测试技巧
- **token_auth.md** - Token认证详解
- **common_patterns.md** - 常见测试模式

## 适用场景

✅ **适合使用**:
- 快速验证云函数逻辑
- 调试后端API
- 测试参数处理
- 验证数据库操作
- 测试错误处理
- 批量测试不同参数

❌ **不适合使用**:
- 复杂的认证流程测试
- 验证前端UI显示效果
- 测试依赖浏览器特性的功能
- 文件上传下载场景（需要额外配置）

## 最佳实践

1. **测试前准备**: 先获取正确的云函数URL和必要的认证token
2. **参数验证**: 确保JSON格式正确，使用jq等工具验证
3. **保存脚本**: 将常用测试保存为.sh文件方便重复使用
4. **渐进测试**: 从简单场景开始，逐步增加复杂度
5. **记录结果**: 保存测试响应便于对比和分析

## 示例场景

### 场景1: 部署后快速验证
```bash
# 测试云函数是否正常响应
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"ping"}' && echo "✅ 云函数运行正常"
```

### 场景2: 批量测试边界情况
```bash
# 测试空参数
curl -X POST https://url -H "Content-Type: application/json" -d '{"action":"search","keyword":""}'

# 测试特殊字符
curl -X POST https://url -H "Content-Type: application/json" -d '{"action":"search","keyword":"<script>"}'

# 测试超长输入
curl -X POST https://url -H "Content-Type: application/json" -d '{"action":"search","keyword":"'$(python3 -c 'print("a"*10000)')'"}'
```

### 场景3: 性能测试
```bash
# 使用time命令测试响应时间
time curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"complexQuery"}'
```

## 工具推荐

- **jq**: JSON格式化和解析工具
- **httpie**: 更友好的HTTP客户端（curl替代品）
- **Postman**: 可视化API测试工具（适合保存测试集合）
- **curl**: 命令行HTTP工具（本skill主要使用）

## 注意事项

- 确保云函数已启用URL化访问
- 注意token的有效期，过期需重新获取
- 测试生产环境时谨慎操作，避免产生脏数据
- 敏感信息不要明文保存在脚本中
- 大量测试时注意云函数调用次数限制

## 更新记录

- 2026-01-27: 初始版本创建
