# Token认证详解

## 为什么需要Token

云函数通常需要验证用户身份，防止未授权访问。uniCloud使用`uniIdToken`进行用户身份验证。

## 从浏览器获取Token

### 方法1: 使用浏览器开发者工具

1. 打开你的uniapp应用网页
2. 按F12打开开发者工具
3. 切换到Console（控制台）标签
4. 输入以下命令：

```javascript
// 获取token
localStorage.getItem('uniIdToken')

// 或者查看所有uni相关的存储
Object.keys(localStorage).filter(k => k.includes('uni'))
```

5. 复制输出的token字符串

### 方法2: 使用Application标签

1. 打开开发者工具
2. 切换到Application标签
3. 展开左侧的Local Storage
4. 找到你的域名
5. 在右侧列表中找到`uniIdToken`
6. 复制Value列的值

### 方法3: 使用代码获取

在浏览器console中执行：
```javascript
// 获取并复制到剪贴板
copy(localStorage.getItem('uniIdToken'))
```

## 在curl中使用Token

### 方式1: Authorization Header
```bash
TOKEN="你的token字符串"

curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"action":"getUserInfo"}'
```

### 方式2: uniIdToken Header（推荐）
```bash
TOKEN="你的token字符串"

curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $TOKEN" \
  -d '{"action":"getUserInfo"}'
```

### 方式3: 在请求体中传递
```bash
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{
    "action": "getUserInfo",
    "uniIdToken": "你的token字符串"
  }'
```

## Token管理脚本

### 保存token到环境变量
```bash
# 创建 .env 文件
echo 'export UNICLOUD_TOKEN="your-token-here"' > .env

# 使用前加载
source .env

# 测试
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $UNICLOUD_TOKEN" \
  -d '{"action":"test"}'
```

### 创建Token管理脚本

创建 `token-helper.sh`:
```bash
#!/bin/bash

TOKEN_FILE=".token"

# 保存token
save_token() {
    echo "$1" > $TOKEN_FILE
    echo "Token saved successfully"
}

# 获取token
get_token() {
    if [ -f $TOKEN_FILE ]; then
        cat $TOKEN_FILE
    else
        echo "Error: No token found. Use 'save_token YOUR_TOKEN' first" >&2
        exit 1
    fi
}

# 测试token有效性
test_token() {
    local token=$(get_token)
    curl -X POST https://your-cloud-function-url \
      -H "Content-Type: application/json" \
      -H "uniIdToken: $token" \
      -d '{"action":"ping"}'
}

# 根据参数调用不同功能
case "$1" in
    save)
        save_token "$2"
        ;;
    get)
        get_token
        ;;
    test)
        test_token
        ;;
    *)
        echo "Usage: $0 {save|get|test} [token]"
        exit 1
        ;;
esac
```

使用方法：
```bash
# 保存token
./token-helper.sh save "your-token-here"

# 获取token
TOKEN=$(./token-helper.sh get)

# 测试token
./token-helper.sh test
```

## 认证失败处理

### 常见错误响应

**401 Unauthorized**
```json
{
  "code": 401,
  "message": "token无效或已过期"
}
```

**403 Forbidden**
```json
{
  "code": 403,
  "message": "无权限访问"
}
```

### 调试认证问题

1. **确认token格式**
```bash
# token应该是一个较长的字符串
echo $TOKEN | wc -c
# 输出应该大于50
```

2. **检查token是否正确传递**
```bash
# 使用-v查看请求头
curl -v -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $TOKEN" \
  -d '{"action":"test"}' 2>&1 | grep "uniIdToken"
```

3. **测试token有效期**
```bash
# 如果返回401，token可能已过期，需重新登录获取
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $TOKEN" \
  -d '{"action":"checkToken"}'
```

## 多用户测试

### 创建多用户token配置

创建 `tokens.json`:
```json
{
  "admin": "admin-token-here",
  "user1": "user1-token-here",
  "user2": "user2-token-here",
  "guest": "guest-token-here"
}
```

使用脚本测试：
```bash
#!/bin/bash

# 读取tokens
ADMIN_TOKEN=$(jq -r '.admin' tokens.json)
USER1_TOKEN=$(jq -r '.user1' tokens.json)

# 测试管理员权限
echo "Testing admin user:"
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $ADMIN_TOKEN" \
  -d '{"action":"deleteUser","userId":"123"}'

# 测试普通用户权限
echo "Testing normal user:"
curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $USER1_TOKEN" \
  -d '{"action":"deleteUser","userId":"123"}'
```

## 安全最佳实践

### 1. 不要提交token到版本控制
```bash
# .gitignore
.token
.env
tokens.json
```

### 2. 使用环境变量
```bash
# 临时使用（当前shell有效）
export UNICLOUD_TOKEN="your-token"

# 持久使用（添加到 ~/.zshrc 或 ~/.bashrc）
echo 'export UNICLOUD_TOKEN="your-token"' >> ~/.zshrc
```

### 3. Token加密存储
```bash
# 使用base64简单编码（不是真正加密，只是混淆）
echo "your-token" | base64 > .token.enc

# 使用时解码
TOKEN=$(base64 -d < .token.enc)
```

### 4. 定期更新token
```bash
#!/bin/bash
# 检查token年龄
TOKEN_FILE=".token"
if [ -f $TOKEN_FILE ]; then
    AGE=$(($(date +%s) - $(stat -f %m $TOKEN_FILE)))
    DAYS=$((AGE / 86400))

    if [ $DAYS -gt 7 ]; then
        echo "Warning: Token is $DAYS days old. Consider refreshing."
    fi
fi
```

## 自动刷新Token

### 方案1: 使用登录接口刷新
```bash
#!/bin/bash

login_and_save_token() {
    local response=$(curl -X POST https://your-cloud-function-url \
      -H "Content-Type: application/json" \
      -d '{
        "action": "login",
        "username": "'"$1"'",
        "password": "'"$2"'"
      }')

    local token=$(echo $response | jq -r '.data.token')

    if [ "$token" != "null" ]; then
        echo $token > .token
        echo "Token refreshed successfully"
    else
        echo "Login failed" >&2
        exit 1
    fi
}

# 使用
# login_and_save_token "username" "password"
```

### 方案2: 从refresh token获取新token
```bash
refresh_token() {
    local refresh_token=$(cat .refresh_token)

    local response=$(curl -X POST https://your-cloud-function-url \
      -H "Content-Type: application/json" \
      -d '{
        "action": "refreshToken",
        "refreshToken": "'"$refresh_token"'"
      }')

    local new_token=$(echo $response | jq -r '.data.token')
    echo $new_token > .token
}
```

## 在CI/CD中使用Token

### GitHub Actions示例
```yaml
name: Test Cloud Functions

on: [push]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2

      - name: Test with token
        env:
          UNICLOUD_TOKEN: ${{ secrets.UNICLOUD_TOKEN }}
        run: |
          curl -X POST https://your-cloud-function-url \
            -H "Content-Type: application/json" \
            -H "uniIdToken: $UNICLOUD_TOKEN" \
            -d '{"action":"test"}'
```

## 相关文档

- [basic_usage.md](./basic_usage.md) - 基础用法
- [advanced_testing.md](./advanced_testing.md) - 高级测试技巧
- [common_patterns.md](./common_patterns.md) - 常见模式
