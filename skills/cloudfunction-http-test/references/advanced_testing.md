# 高级测试技巧

## 批量测试自动化

### 测试套件脚本

创建 `test-suite.sh`:
```bash
#!/bin/bash

# 配置
URL="https://your-cloud-function-url"
TOKEN=$(cat .token)

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m' # No Color

# 测试结果统计
TOTAL=0
PASSED=0
FAILED=0

# 测试函数
test_case() {
    local name="$1"
    local data="$2"
    local expected_code="$3"

    TOTAL=$((TOTAL + 1))
    echo -n "Testing: $name ... "

    response=$(curl -s -X POST $URL \
      -H "Content-Type: application/json" \
      -H "uniIdToken: $TOKEN" \
      -d "$data")

    code=$(echo $response | jq -r '.code')

    if [ "$code" == "$expected_code" ]; then
        echo -e "${GREEN}PASSED${NC}"
        PASSED=$((PASSED + 1))
    else
        echo -e "${RED}FAILED${NC}"
        echo "  Expected code: $expected_code"
        echo "  Got code: $code"
        echo "  Response: $response"
        FAILED=$((FAILED + 1))
    fi
}

# 执行测试
echo "Starting test suite..."
echo "========================"

test_case "Ping test" '{"action":"ping"}' "0"
test_case "Get list" '{"action":"getList","page":1}' "0"
test_case "Invalid action" '{"action":"invalid"}' "400"
test_case "Missing params" '{"action":"getDetail"}' "400"
test_case "Valid detail" '{"action":"getDetail","id":"123"}' "0"

# 输出结果
echo "========================"
echo "Total: $TOTAL"
echo -e "${GREEN}Passed: $PASSED${NC}"
echo -e "${RED}Failed: $FAILED${NC}"

# 退出码
if [ $FAILED -gt 0 ]; then
    exit 1
fi
```

### 参数化测试

创建 `param-test.sh`:
```bash
#!/bin/bash

URL="https://your-cloud-function-url"

# 测试不同的pageSize值
for size in 1 10 50 100 500; do
    echo "Testing pageSize=$size"
    curl -X POST $URL \
      -H "Content-Type: application/json" \
      -d "{\"action\":\"getList\",\"pageSize\":$size}" | jq .
    echo ""
done

# 测试不同的关键词
for keyword in "测试" "" "特殊字符<>" "很长的字符串$(python3 -c 'print("a"*1000)')"; do
    echo "Testing keyword=$keyword"
    curl -X POST $URL \
      -H "Content-Type: application/json" \
      -d "{\"action\":\"search\",\"keyword\":\"$keyword\"}" | jq .code
    echo ""
done
```

## 性能测试

### 响应时间测量

```bash
#!/bin/bash

# 单次测试
echo "Single request timing:"
time curl -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"test"}' > /dev/null

# 详细时间统计
curl -w "\
Time details:\n\
  DNS lookup:     %{time_namelookup}s\n\
  TCP connect:    %{time_connect}s\n\
  TLS handshake:  %{time_appconnect}s\n\
  Pre-transfer:   %{time_pretransfer}s\n\
  Start-transfer: %{time_starttransfer}s\n\
  Total:          %{time_total}s\n\
  HTTP code:      %{http_code}\n" \
  -o /dev/null -s \
  -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"test"}'
```

### 并发测试

使用 `parallel` 工具：
```bash
#!/bin/bash

# 安装 GNU parallel
# macOS: brew install parallel
# Linux: apt-get install parallel

URL="https://your-cloud-function-url"

# 并发10个请求
seq 10 | parallel -j 10 "curl -s -X POST $URL \
  -H 'Content-Type: application/json' \
  -d '{\"action\":\"test\"}' | jq -r '.code'"

# 带统计的并发测试
echo "Running 100 concurrent requests..."
time seq 100 | parallel -j 20 --bar "curl -s -X POST $URL \
  -H 'Content-Type: application/json' \
  -d '{\"action\":\"test\"}' > /dev/null"
```

### 压力测试

使用 `ab` (Apache Bench):
```bash
# 安装 ab (通常随Apache一起安装)
# macOS: brew install httpd
# Linux: apt-get install apache2-utils

# 100个请求，并发10个
ab -n 100 -c 10 -p data.json -T application/json \
  https://your-cloud-function-url

# data.json 内容
echo '{"action":"test"}' > data.json
```

使用 `wrk`:
```bash
# 安装 wrk
# macOS: brew install wrk
# Linux: git clone https://github.com/wg/wrk && cd wrk && make

# 10秒压测，2个线程，10个连接
wrk -t2 -c10 -d10s \
  -s post.lua \
  https://your-cloud-function-url

# post.lua 内容
# wrk.method = "POST"
# wrk.body = '{"action":"test"}'
# wrk.headers["Content-Type"] = "application/json"
```

## 边界测试

### 空值测试
```bash
#!/bin/bash

URL="https://your-cloud-function-url"

echo "Testing empty/null values:"

# 空字符串
curl -X POST $URL -H "Content-Type: application/json" \
  -d '{"action":"test","value":""}' | jq .

# null值
curl -X POST $URL -H "Content-Type: application/json" \
  -d '{"action":"test","value":null}' | jq .

# 缺失字段
curl -X POST $URL -H "Content-Type: application/json" \
  -d '{"action":"test"}' | jq .

# 空对象
curl -X POST $URL -H "Content-Type: application/json" \
  -d '{}' | jq .
```

### 特殊字符测试
```bash
#!/bin/bash

URL="https://your-cloud-function-url"

# XSS测试
curl -X POST $URL -H "Content-Type: application/json" \
  -d '{"action":"test","input":"<script>alert(1)</script>"}' | jq .

# SQL注入测试
curl -X POST $URL -H "Content-Type: application/json" \
  -d '{"action":"test","input":"1 OR 1=1"}' | jq .

# Unicode字符
curl -X POST $URL -H "Content-Type: application/json" \
  -d '{"action":"test","input":"😀🎉中文测试"}' | jq .

# 超长字符串
long_string=$(python3 -c 'print("a"*10000)')
curl -X POST $URL -H "Content-Type: application/json" \
  -d "{\"action\":\"test\",\"input\":\"$long_string\"}" | jq .code
```

### 数值边界测试
```bash
#!/bin/bash

URL="https://your-cloud-function-url"

# 测试各种数值
for value in 0 -1 2147483647 -2147483648 999999999999; do
    echo "Testing value=$value"
    curl -X POST $URL -H "Content-Type: application/json" \
      -d "{\"action\":\"test\",\"number\":$value}" | jq .code
done
```

## 错误场景测试

### 网络错误模拟
```bash
#!/bin/bash

# 超时测试
curl --max-time 1 -X POST https://your-cloud-function-url \
  -H "Content-Type: application/json" \
  -d '{"action":"slowOperation"}'

# 重试机制测试
for i in {1..3}; do
    echo "Attempt $i"
    curl --max-time 5 --retry 2 -X POST https://your-cloud-function-url \
      -H "Content-Type: application/json" \
      -d '{"action":"test"}' || echo "Failed"
    sleep 1
done
```

### 错误响应收集
```bash
#!/bin/bash

URL="https://your-cloud-function-url"
ERROR_LOG="errors.log"

# 清空日志
> $ERROR_LOG

test_with_log() {
    local data="$1"
    response=$(curl -s -X POST $URL \
      -H "Content-Type: application/json" \
      -d "$data")

    code=$(echo $response | jq -r '.code')

    if [ "$code" != "0" ]; then
        echo "=== Error at $(date) ===" >> $ERROR_LOG
        echo "Request: $data" >> $ERROR_LOG
        echo "Response: $response" >> $ERROR_LOG
        echo "" >> $ERROR_LOG
    fi
}

# 执行各种测试
test_with_log '{"action":"invalid"}'
test_with_log '{"action":"test","id":""}'
test_with_log '{}'

# 查看错误日志
cat $ERROR_LOG
```

## 数据对比测试

### 响应一致性测试
```bash
#!/bin/bash

URL="https://your-cloud-function-url"
DATA='{"action":"getList","page":1}'

# 多次请求对比
for i in {1..5}; do
    curl -s -X POST $URL \
      -H "Content-Type: application/json" \
      -d "$DATA" > "response_$i.json"
done

# 对比结果
diff response_1.json response_2.json && echo "Response 1 and 2 match"
diff response_2.json response_3.json && echo "Response 2 and 3 match"
```

### 多版本对比
```bash
#!/bin/bash

# 对比新旧版本
OLD_URL="https://old-version.com/function"
NEW_URL="https://new-version.com/function"
DATA='{"action":"test"}'

echo "Old version:"
curl -s -X POST $OLD_URL -H "Content-Type: application/json" -d "$DATA" | jq . > old.json

echo "New version:"
curl -s -X POST $NEW_URL -H "Content-Type: application/json" -d "$DATA" | jq . > new.json

# 对比结果
diff old.json new.json
```

## Mock数据生成

### 随机测试数据
```bash
#!/bin/bash

URL="https://your-cloud-function-url"

# 使用Python生成随机数据
python3 << 'EOF'
import json
import random
import string

def random_string(length=10):
    return ''.join(random.choices(string.ascii_letters, k=length))

for _ in range(10):
    data = {
        "action": "create",
        "name": random_string(),
        "age": random.randint(18, 80),
        "email": f"{random_string()}@example.com"
    }
    print(json.dumps(data))
EOF
```

### 基于模板的数据生成
```bash
#!/bin/bash

# 创建数据模板
cat > template.json << 'EOF'
{
  "action": "createUser",
  "name": "{{name}}",
  "age": {{age}},
  "email": "{{email}}"
}
EOF

# 批量生成并测试
names=("张三" "李四" "王五" "赵六")
for name in "${names[@]}"; do
    age=$((RANDOM % 63 + 18))
    email="${name}@example.com"

    # 替换模板
    data=$(cat template.json | \
      sed "s/{{name}}/$name/" | \
      sed "s/{{age}}/$age/" | \
      sed "s/{{email}}/$email/")

    echo "Creating user: $name"
    curl -X POST $URL \
      -H "Content-Type: application/json" \
      -d "$data" | jq .
done
```

## CI/CD集成

### Jenkins Pipeline示例
```groovy
pipeline {
    agent any

    stages {
        stage('Test Cloud Function') {
            steps {
                script {
                    def response = sh(
                        script: '''
                            curl -s -X POST https://your-cloud-function-url \
                              -H "Content-Type: application/json" \
                              -H "uniIdToken: ${UNICLOUD_TOKEN}" \
                              -d '{"action":"healthCheck"}'
                        ''',
                        returnStdout: true
                    ).trim()

                    def json = readJSON text: response
                    if (json.code != 0) {
                        error("Cloud function test failed")
                    }
                }
            }
        }
    }
}
```

### GitLab CI示例
```yaml
test-cloud-function:
  stage: test
  script:
    - |
      response=$(curl -s -X POST https://your-cloud-function-url \
        -H "Content-Type: application/json" \
        -H "uniIdToken: $UNICLOUD_TOKEN" \
        -d '{"action":"test"}')
      code=$(echo $response | jq -r '.code')
      if [ "$code" != "0" ]; then
        echo "Test failed"
        exit 1
      fi
```

## 监控和告警

### 简单监控脚本
```bash
#!/bin/bash

URL="https://your-cloud-function-url"
WEBHOOK="https://your-webhook-url"

while true; do
    response=$(curl -s -X POST $URL \
      -H "Content-Type: application/json" \
      -d '{"action":"healthCheck"}')

    code=$(echo $response | jq -r '.code')

    if [ "$code" != "0" ]; then
        # 发送告警
        curl -X POST $WEBHOOK \
          -H "Content-Type: application/json" \
          -d "{\"text\":\"Cloud function health check failed: $response\"}"
    fi

    sleep 60  # 每分钟检查一次
done
```

## 相关文档

- [basic_usage.md](./basic_usage.md) - 基础用法
- [token_auth.md](./token_auth.md) - Token认证
- [common_patterns.md](./common_patterns.md) - 常见模式
