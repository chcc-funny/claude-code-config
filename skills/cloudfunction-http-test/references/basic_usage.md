# 基础用法指南

## 云函数URL化地址获取

在uniCloud控制台：
1. 进入云函数列表
2. 点击要测试的云函数
3. 选择"云函数URL化"
4. 开启URL化访问，获取HTTP触发URL

示例URL格式：
```
https://fc-xxxxxxxx.service.tcloudbase.com/your-function
```

## 最简单的测试

### 1. GET请求测试
```bash
curl https://your-cloud-function-url
```

### 2. POST请求测试
```bash
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{}'
```

### 3. 带参数的POST请求
```bash
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"getList","page":1,"pageSize":10}'
```

## curl命令参数说明

| 参数 | 说明 | 示例 |
|------|------|------|
| `-X` | 指定HTTP方法 | `-X POST` |
| `-H` | 添加请求头 | `-H "Content-Type: application/json"` |
| `-d` | 发送数据 | `-d '{"key":"value"}'` |
| `-i` | 显示响应头 | `-i` |
| `-v` | 显示详细信息 | `-v` |
| `-o` | 保存响应到文件 | `-o response.json` |
| `--silent` | 静默模式 | `--silent` |

## 典型测试流程

### 步骤1: 测试连通性
```bash
# 确认云函数可以访问
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"ping"}'
```

预期响应：
```json
{
  "code": 0,
  "message": "success",
  "data": "pong"
}
```

### 步骤2: 测试基础功能
```bash
# 测试获取列表
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"getList"}'
```

### 步骤3: 测试参数传递
```bash
# 测试带参数的请求
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"getDetail","id":"123"}'
```

### 步骤4: 测试错误处理
```bash
# 故意传入错误参数
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"getDetail","id":""}'
```

## 响应结果分析

### 成功响应示例
```json
{
  "code": 0,
  "message": "success",
  "data": {
    "list": [...],
    "total": 100
  }
}
```

### 错误响应示例
```json
{
  "code": 400,
  "message": "参数错误",
  "data": null
}
```

### HTTP状态码含义

| 状态码 | 含义 | 常见原因 |
|--------|------|----------|
| 200 | 成功 | 请求正常处理 |
| 400 | 请求错误 | 参数格式错误 |
| 401 | 未授权 | token缺失或无效 |
| 403 | 禁止访问 | 权限不足 |
| 500 | 服务器错误 | 云函数内部错误 |

## 调试技巧

### 查看完整请求响应
```bash
curl -v -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"test"}'
```

输出示例：
```
> POST /your-function HTTP/1.1
> Host: fc-xxxxxxxx.service.tcloudbase.com
> Content-Type: application/json
>
< HTTP/1.1 200 OK
< Content-Type: application/json
<
{"code":0,"message":"success","data":{}}
```

### 格式化JSON输出
```bash
# 使用jq格式化
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"test"}' | jq .

# 使用python格式化
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"test"}' | python3 -m json.tool
```

### 保存响应便于分析
```bash
# 保存到文件
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"test"}' > response.json

# 查看文件
cat response.json | jq .
```

## 常见问题

### Q: curl命令在Windows上不工作？
A: Windows PowerShell中需要使用双引号，且JSON内的双引号需要转义：
```powershell
curl -X POST https://your-cloud-function-url -H "Content-Type: application/json" -d "{\"action\":\"test\"}"
```
或者使用Git Bash、WSL等类Unix环境。

### Q: 如何测试中文参数？
A: 确保终端支持UTF-8编码：
```bash
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json; charset=utf-8" \
  -d '{"action":"search","keyword":"测试"}'
```

### Q: 响应被截断怎么办？
A: 保存到文件查看完整内容：
```bash
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"test"}' -o response.json
```

### Q: 如何提高测试效率？
A: 创建测试脚本：
```bash
#!/bin/bash
URL="https://your-cloud-function-url"

# 测试1: ping
echo "Test 1: Ping"
curl -X POST $URL -H "Content-Type: application/json" -d '{"action":"ping"}'
echo ""

# 测试2: getList
echo "Test 2: Get List"
curl -X POST $URL -H "Content-Type: application/json" -d '{"action":"getList"}'
echo ""
```

保存为`test.sh`，然后：
```bash
chmod +x test.sh
./test.sh
```

## 下一步

- 查看 [advanced_testing.md](./advanced_testing.md) 了解高级测试技巧
- 查看 [token_auth.md](./token_auth.md) 学习如何处理认证
- 查看 [common_patterns.md](./common_patterns.md) 查看常见测试模式
