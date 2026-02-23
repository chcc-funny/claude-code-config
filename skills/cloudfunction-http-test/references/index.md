# 云函数HTTP测试 - 参考文档索引

本文档提供了云函数HTTP测试skill的完整参考资料。

## 文档结构

### 入门指南
- **[basic_usage.md](./basic_usage.md)** - 基础用法和入门指南
  - 云函数URL化地址获取
  - curl命令基础
  - 典型测试流程
  - 响应结果分析
  - 常见问题解答

### 认证授权
- **[token_auth.md](./token_auth.md)** - Token认证详解
  - 从浏览器获取token
  - 在curl中使用token
  - Token管理脚本
  - 多用户测试
  - 安全最佳实践

### 高级功能
- **[advanced_testing.md](./advanced_testing.md)** - 高级测试技巧
  - 批量测试自动化
  - 性能测试
  - 边界测试
  - 错误场景测试
  - CI/CD集成

### 实战案例
- **[common_patterns.md](./common_patterns.md)** - 常见测试模式
  - CRUD操作测试
  - 分页测试
  - 搜索和过滤测试
  - 批量操作测试
  - 权限测试

## 快速导航

### 按使用场景

#### 新手入门
1. 阅读 [basic_usage.md](./basic_usage.md) 了解基础概念
2. 尝试简单的GET/POST请求
3. 学习如何分析响应结果

#### 需要认证的云函数
1. 阅读 [token_auth.md](./token_auth.md) 了解如何获取token
2. 学习不同的token传递方式
3. 了解token管理最佳实践

#### 自动化测试
1. 阅读 [advanced_testing.md](./advanced_testing.md) 的批量测试部分
2. 创建测试套件脚本
3. 集成到CI/CD流程

#### 性能优化
1. 阅读 [advanced_testing.md](./advanced_testing.md) 的性能测试部分
2. 使用提供的工具进行压力测试
3. 分析响应时间和瓶颈

#### 具体功能测试
1. 阅读 [common_patterns.md](./common_patterns.md) 找到对应的测试模式
2. 根据示例代码调整参数
3. 创建自己的测试脚本

### 按技术栈

#### curl用户
- [basic_usage.md](./basic_usage.md) - curl命令详解
- [token_auth.md](./token_auth.md) - 在curl中使用token
- [common_patterns.md](./common_patterns.md) - curl测试脚本示例

#### Shell脚本开发者
- [advanced_testing.md](./advanced_testing.md) - 测试自动化脚本
- [common_patterns.md](./common_patterns.md) - 批量操作脚本
- [token_auth.md](./token_auth.md) - Token管理脚本

#### CI/CD工程师
- [advanced_testing.md](./advanced_testing.md) - CI/CD集成示例
- [token_auth.md](./token_auth.md) - 在CI/CD中使用token
- [advanced_testing.md](./advanced_testing.md) - 监控和告警

#### 测试工程师
- [advanced_testing.md](./advanced_testing.md) - 完整测试策略
- [common_patterns.md](./common_patterns.md) - 各类测试模式
- [advanced_testing.md](./advanced_testing.md) - 边界和错误测试

## 常用命令速查

### 基础测试
```bash
# 简单POST请求
curl -X POST https://your-url -H "Content-Type: application/json" -d '{"action":"test"}'

# 带token的请求
curl -X POST https://your-url -H "Content-Type: application/json" -H "uniIdToken: $TOKEN" -d '{"action":"test"}'

# 格式化输出
curl -X POST https://your-url -H "Content-Type: application/json" -d '{"action":"test"}' | jq .
```

### 调试命令
```bash
# 查看详细信息
curl -v -X POST https://your-url -H "Content-Type: application/json" -d '{"action":"test"}'

# 显示响应头
curl -i -X POST https://your-url -H "Content-Type: application/json" -d '{"action":"test"}'

# 测量响应时间
time curl -X POST https://your-url -H "Content-Type: application/json" -d '{"action":"test"}'
```

### 保存和分析
```bash
# 保存响应
curl -X POST https://your-url -H "Content-Type: application/json" -d '{"action":"test"}' -o response.json

# 提取特定字段
curl -s -X POST https://your-url -H "Content-Type: application/json" -d '{"action":"test"}' | jq '.data.total'
```

## 工具推荐

### 必备工具
- **curl** - HTTP客户端，skill的核心工具
- **jq** - JSON处理工具，用于格式化和提取数据

### 可选工具
- **httpie** - 更友好的HTTP客户端
- **ab (Apache Bench)** - 性能测试工具
- **wrk** - 高性能HTTP基准测试工具
- **parallel** - GNU并行处理工具

### 安装命令

macOS:
```bash
brew install curl jq httpie wrk parallel
```

Linux (Ubuntu/Debian):
```bash
apt-get install curl jq httpie apache2-utils parallel
```

## 学习路径

### 第1周：基础入门
- [ ] 完成 [basic_usage.md](./basic_usage.md) 的所有示例
- [ ] 掌握基本的curl命令
- [ ] 能够分析简单的API响应

### 第2周：认证和安全
- [ ] 学习 [token_auth.md](./token_auth.md) 的token获取方法
- [ ] 创建自己的token管理脚本
- [ ] 了解安全最佳实践

### 第3周：自动化测试
- [ ] 阅读 [advanced_testing.md](./advanced_testing.md) 的自动化部分
- [ ] 创建第一个测试套件脚本
- [ ] 实现参数化测试

### 第4周：高级技巧
- [ ] 学习性能测试方法
- [ ] 掌握边界和错误测试
- [ ] 了解CI/CD集成方式

## 问题排查

### 连接问题
参考 [basic_usage.md](./basic_usage.md) 的"常见问题"部分

### 认证问题
参考 [token_auth.md](./token_auth.md) 的"认证失败处理"部分

### 性能问题
参考 [advanced_testing.md](./advanced_testing.md) 的"性能测试"部分

## 贡献指南

如果你发现文档中的错误或有改进建议，请：
1. 记录具体的问题或建议
2. 提供改进的示例代码
3. 说明你的使用场景

## 更新日志

- 2026-01-27: 初始版本发布
  - 创建基础用法文档
  - 添加token认证指南
  - 完成高级测试技巧
  - 整理常见测试模式

## 相关资源

### uniCloud官方文档
- [云函数文档](https://uniapp.dcloud.net.cn/uniCloud/cf-functions.html)
- [云数据库文档](https://uniapp.dcloud.net.cn/uniCloud/hellodb.html)
- [uni-id文档](https://uniapp.dcloud.net.cn/uniCloud/uni-id.html)

### 相关技术文档
- [curl官方文档](https://curl.se/docs/)
- [jq官方手册](https://stedolan.github.io/jq/manual/)
- [HTTP状态码详解](https://developer.mozilla.org/zh-CN/docs/Web/HTTP/Status)

## 反馈

如有问题或建议，欢迎通过以下方式反馈：
- 在使用skill时直接向Claude提问
- 记录问题和改进建议
- 分享你的使用经验和最佳实践
