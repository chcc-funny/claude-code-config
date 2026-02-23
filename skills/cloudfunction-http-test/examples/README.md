# 示例脚本说明

本目录包含一些实用的示例脚本，帮助你快速开始使用云函数HTTP测试。

## 可用脚本

### 1. quick-test.sh
快速测试脚本，执行一组基础的云函数测试。

**使用方法:**
```bash
# 基础测试（无需认证）
./quick-test.sh https://your-cloud-function-url

# 带token的测试
./quick-test.sh https://your-cloud-function-url your-token-here

# 使用保存的token
./quick-test.sh https://your-cloud-function-url $(cat .token)
```

**功能:**
- 连通性测试（ping）
- 基础功能测试（getList, getDetail）
- 参数验证测试
- 带颜色的输出和错误提示

### 2. get-token.sh
辅助脚本，帮助从浏览器localStorage获取并保存token。

**使用方法:**
```bash
./get-token.sh
```

按照提示操作即可。token将被保存到`.token`文件中。

**功能:**
- 交互式获取token
- 保存到`.token`文件
- 自动创建/更新`.gitignore`
- Token有效性简单检查

## 使用流程

### 第一次使用

1. **使脚本可执行**
   ```bash
   chmod +x examples/*.sh
   ```

2. **获取token（如需要）**
   ```bash
   cd examples
   ./get-token.sh
   ```

3. **运行快速测试**
   ```bash
   ./quick-test.sh https://your-cloud-function-url $(cat .token)
   ```

### 日常使用

```bash
# 进入examples目录
cd ~/.claude/skills/cloudfunction-http-test/examples

# 运行测试
./quick-test.sh https://your-url $(cat .token)
```

## 自定义测试

你可以基于这些示例脚本创建自己的测试脚本：

### 创建自定义测试
```bash
# 复制quick-test.sh作为模板
cp quick-test.sh my-custom-test.sh

# 编辑添加你的测试用例
vim my-custom-test.sh

# 运行
./my-custom-test.sh https://your-url $(cat .token)
```

### 测试函数模板
在你的自定义脚本中添加测试：

```bash
# 添加到脚本中
run_test "测试名称" '{
  "action": "yourAction",
  "param1": "value1",
  "param2": "value2"
}'
```

## 进阶用法

### 批量测试多个环境
```bash
#!/bin/bash

# 环境配置
declare -A ENVS
ENVS[dev]="https://dev-url"
ENVS[staging]="https://staging-url"
ENVS[prod]="https://prod-url"

# 对每个环境执行测试
for env in "${!ENVS[@]}"; do
    echo "Testing $env environment..."
    ./quick-test.sh "${ENVS[$env]}" $(cat .token)
    echo ""
done
```

### 定时监控
```bash
#!/bin/bash

# 每5分钟执行一次健康检查
while true; do
    echo "Running health check at $(date)"
    ./quick-test.sh https://your-url $(cat .token) | grep -E "(成功|失败)"
    sleep 300
done
```

### 结合jq进行数据分析
```bash
#!/bin/bash

URL="https://your-url"
TOKEN=$(cat .token)

# 获取并分析数据
response=$(curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $TOKEN" \
  -d '{"action":"getList"}')

# 提取并分析
total=$(echo $response | jq '.data.total')
items=$(echo $response | jq '.data.list | length')

echo "总数: $total"
echo "当前页: $items"
echo "进度: $(( items * 100 / total ))%"
```

## 故障排查

### 脚本无法执行
```bash
# 确保脚本有执行权限
chmod +x *.sh

# 检查shell解释器
head -1 quick-test.sh  # 应该显示 #!/bin/bash
```

### Token失效
```bash
# 重新获取token
./get-token.sh

# 验证token
TOKEN=$(cat .token)
echo "Token长度: ${#TOKEN}"
```

### 连接失败
```bash
# 检查URL是否正确
curl -v https://your-url

# 检查网络
ping your-domain
```

## 依赖工具

确保安装了以下工具：

```bash
# macOS
brew install curl jq

# Linux (Ubuntu/Debian)
apt-get install curl jq

# 验证安装
curl --version
jq --version
```

## 相关文档

- [basic_usage.md](../references/basic_usage.md) - 基础用法
- [token_auth.md](../references/token_auth.md) - Token认证
- [advanced_testing.md](../references/advanced_testing.md) - 高级测试技巧
- [common_patterns.md](../references/common_patterns.md) - 常见测试模式

## 贡献

如果你创建了有用的测试脚本，欢迎分享：
1. 确保脚本有清晰的注释
2. 添加使用说明
3. 包含示例输出
