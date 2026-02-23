# 常见测试模式

## CRUD操作测试

### Create (创建)
```bash
#!/bin/bash

URL="https://your-cloud-function-url"
TOKEN=$(cat .token)

# 创建新记录
create_user() {
    curl -X POST $URL \
      -H "Content-Type: application/json" \
      -H "uniIdToken: $TOKEN" \
      -d '{
        "action": "createUser",
        "name": "张三",
        "age": 25,
        "email": "zhangsan@example.com"
      }' | jq .
}

create_user
```

### Read (读取)
```bash
# 获取单条记录
get_user() {
    local user_id="$1"
    curl -X POST $URL \
      -H "Content-Type: application/json" \
      -H "uniIdToken: $TOKEN" \
      -d "{
        \"action\": \"getUser\",
        \"userId\": \"$user_id\"
      }" | jq .
}

# 获取列表
get_user_list() {
    curl -X POST $URL \
      -H "Content-Type: application/json" \
      -H "uniIdToken: $TOKEN" \
      -d '{
        "action": "getUserList",
        "page": 1,
        "pageSize": 10
      }' | jq .
}

get_user "user_123"
get_user_list
```

### Update (更新)
```bash
# 更新记录
update_user() {
    local user_id="$1"
    curl -X POST $URL \
      -H "Content-Type: application/json" \
      -H "uniIdToken: $TOKEN" \
      -d "{
        \"action\": \"updateUser\",
        \"userId\": \"$user_id\",
        \"name\": \"李四\",
        \"age\": 26
      }" | jq .
}

update_user "user_123"
```

### Delete (删除)
```bash
# 删除记录
delete_user() {
    local user_id="$1"
    curl -X POST $URL \
      -H "Content-Type: application/json" \
      -H "uniIdToken: $TOKEN" \
      -d "{
        \"action\": \"deleteUser\",
        \"userId\": \"$user_id\"
      }" | jq .
}

# 确认删除
read -p "确定要删除用户 user_123 吗? (y/n) " confirm
if [ "$confirm" = "y" ]; then
    delete_user "user_123"
fi
```

### 完整CRUD流程测试
```bash
#!/bin/bash

URL="https://your-cloud-function-url"
TOKEN=$(cat .token)

echo "=== CRUD Test Suite ==="

# 1. Create
echo "1. Creating user..."
response=$(curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $TOKEN" \
  -d '{
    "action": "createUser",
    "name": "Test User",
    "age": 30
  }')

user_id=$(echo $response | jq -r '.data.userId')
echo "Created user: $user_id"

# 2. Read
echo "2. Reading user..."
curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $TOKEN" \
  -d "{
    \"action\": \"getUser\",
    \"userId\": \"$user_id\"
  }" | jq .

# 3. Update
echo "3. Updating user..."
curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $TOKEN" \
  -d "{
    \"action\": \"updateUser\",
    \"userId\": \"$user_id\",
    \"name\": \"Updated User\"
  }" | jq .

# 4. Delete
echo "4. Deleting user..."
curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $TOKEN" \
  -d "{
    \"action\": \"deleteUser\",
    \"userId\": \"$user_id\"
  }" | jq .

echo "=== Test Complete ==="
```

## 分页测试

### 基础分页
```bash
#!/bin/bash

URL="https://your-cloud-function-url"

# 测试不同页码
for page in 1 2 3; do
    echo "Fetching page $page:"
    curl -s -X POST $URL \
      -H "Content-Type: application/json" \
      -d "{
        \"action\": \"getList\",
        \"page\": $page,
        \"pageSize\": 10
      }" | jq '.data | {total, page, list: .list | length}'
    echo ""
done
```

### 分页完整性测试
```bash
#!/bin/bash

URL="https://your-cloud-function-url"

# 获取总数
response=$(curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -d '{"action":"getList","page":1,"pageSize":10}')

total=$(echo $response | jq -r '.data.total')
page_size=10
total_pages=$(( (total + page_size - 1) / page_size ))

echo "Total items: $total"
echo "Total pages: $total_pages"
echo ""

# 遍历所有页
for ((page=1; page<=total_pages; page++)); do
    echo "Page $page/$total_pages:"
    curl -s -X POST $URL \
      -H "Content-Type: application/json" \
      -d "{
        \"action\": \"getList\",
        \"page\": $page,
        \"pageSize\": $page_size
      }" | jq '.data.list | length'
done
```

## 搜索和过滤测试

### 关键词搜索
```bash
#!/bin/bash

URL="https://your-cloud-function-url"

# 测试不同关键词
keywords=("测试" "用户" "产品" "订单")

for keyword in "${keywords[@]}"; do
    echo "Searching for: $keyword"
    curl -s -X POST $URL \
      -H "Content-Type: application/json" \
      -d "{
        \"action\": \"search\",
        \"keyword\": \"$keyword\"
      }" | jq '.data | {total, results: .list | length}'
    echo ""
done
```

### 多条件过滤
```bash
#!/bin/bash

URL="https://your-cloud-function-url"

# 按状态过滤
for status in "active" "pending" "completed"; do
    echo "Status: $status"
    curl -s -X POST $URL \
      -H "Content-Type: application/json" \
      -d "{
        \"action\": \"getList\",
        \"filter\": {
          \"status\": \"$status\"
        }
      }" | jq '.data.total'
done

# 组合过滤
curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -d '{
    "action": "getList",
    "filter": {
      "status": "active",
      "ageMin": 18,
      "ageMax": 30,
      "city": "北京"
    }
  }' | jq .
```

## 批量操作测试

### 批量创建
```bash
#!/bin/bash

URL="https://your-cloud-function-url"
TOKEN=$(cat .token)

# 批量创建用户
for i in {1..10}; do
    echo "Creating user $i..."
    curl -s -X POST $URL \
      -H "Content-Type: application/json" \
      -H "uniIdToken: $TOKEN" \
      -d "{
        \"action\": \"createUser\",
        \"name\": \"User$i\",
        \"age\": $((20 + i))
      }" | jq '.data.userId'
done
```

### 批量删除
```bash
#!/bin/bash

URL="https://your-cloud-function-url"
TOKEN=$(cat .token)

# 读取待删除的ID列表
user_ids=("id1" "id2" "id3" "id4" "id5")

# 批量删除
curl -X POST $URL \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $TOKEN" \
  -d "{
    \"action\": \"batchDelete\",
    \"userIds\": [\"${user_ids[@]}\"]
  }" | jq .

# 或者逐个删除
for user_id in "${user_ids[@]}"; do
    echo "Deleting $user_id..."
    curl -s -X POST $URL \
      -H "Content-Type: application/json" \
      -H "uniIdToken: $TOKEN" \
      -d "{
        \"action\": \"deleteUser\",
        \"userId\": \"$user_id\"
      }" | jq '.code'
done
```

## 文件上传测试

### Base64编码上传
```bash
#!/bin/bash

URL="https://your-cloud-function-url"
TOKEN=$(cat .token)

# 编码文件
file_path="test.jpg"
file_base64=$(base64 -i $file_path)

# 上传
curl -X POST $URL \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $TOKEN" \
  -d "{
    \"action\": \"uploadFile\",
    \"fileName\": \"test.jpg\",
    \"fileContent\": \"$file_base64\"
  }" | jq .
```

### multipart/form-data上传
```bash
#!/bin/bash

URL="https://your-cloud-function-url/upload"

# 上传文件
curl -X POST $URL \
  -F "file=@test.jpg" \
  -F "action=upload" \
  -F "userId=123" | jq .
```

## 导出数据测试

### 导出为JSON
```bash
#!/bin/bash

URL="https://your-cloud-function-url"
TOKEN=$(cat .token)

# 导出所有数据
curl -X POST $URL \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $TOKEN" \
  -d '{
    "action": "exportData",
    "format": "json"
  }' -o export.json

echo "Data exported to export.json"
```

### 导出为CSV
```bash
#!/bin/bash

URL="https://your-cloud-function-url"
TOKEN=$(cat .token)

# 导出为CSV
curl -X POST $URL \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $TOKEN" \
  -d '{
    "action": "exportData",
    "format": "csv"
  }' -o export.csv

echo "Data exported to export.csv"
cat export.csv
```

## 统计数据测试

### 获取统计信息
```bash
#!/bin/bash

URL="https://your-cloud-function-url"
TOKEN=$(cat .token)

# 用户统计
curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $TOKEN" \
  -d '{
    "action": "getStatistics",
    "type": "user"
  }' | jq .

# 按日期统计
curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $TOKEN" \
  -d '{
    "action": "getStatistics",
    "type": "daily",
    "startDate": "2024-01-01",
    "endDate": "2024-01-31"
  }' | jq .
```

### 聚合查询
```bash
#!/bin/bash

URL="https://your-cloud-function-url"

# 分组统计
curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -d '{
    "action": "aggregate",
    "groupBy": "city",
    "metrics": ["count", "avgAge"]
  }' | jq .
```

## 关联查询测试

### 一对多查询
```bash
#!/bin/bash

URL="https://your-cloud-function-url"

# 获取用户及其订单
curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -d '{
    "action": "getUserWithOrders",
    "userId": "user123"
  }' | jq .
```

### 多对多查询
```bash
#!/bin/bash

URL="https://your-cloud-function-url"

# 获取课程及选课学生
curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -d '{
    "action": "getCourseWithStudents",
    "courseId": "course123"
  }' | jq .
```

## 事务测试

### 模拟事务回滚
```bash
#!/bin/bash

URL="https://your-cloud-function-url"
TOKEN=$(cat .token)

# 测试事务：转账操作
curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $TOKEN" \
  -d '{
    "action": "transfer",
    "fromUserId": "user1",
    "toUserId": "user2",
    "amount": 100
  }' | jq .

# 测试失败场景（余额不足）
curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $TOKEN" \
  -d '{
    "action": "transfer",
    "fromUserId": "user1",
    "toUserId": "user2",
    "amount": 999999
  }' | jq .
```

## 缓存测试

### 测试缓存效果
```bash
#!/bin/bash

URL="https://your-cloud-function-url"

# 第一次请求（无缓存）
echo "First request (no cache):"
time curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -d '{"action":"getList"}' > /dev/null

# 第二次请求（应有缓存）
echo "Second request (with cache):"
time curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -d '{"action":"getList"}' > /dev/null

# 清除缓存
curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -d '{"action":"clearCache"}' | jq .

# 第三次请求（缓存已清除）
echo "Third request (cache cleared):"
time curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -d '{"action":"getList"}' > /dev/null
```

## 权限测试

### 测试不同角色权限
```bash
#!/bin/bash

URL="https://your-cloud-function-url"

# 管理员token
ADMIN_TOKEN="admin-token"
# 普通用户token
USER_TOKEN="user-token"

# 测试管理员权限
echo "Testing admin permission:"
curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $ADMIN_TOKEN" \
  -d '{"action":"deleteUser","userId":"user123"}' | jq .code

# 测试普通用户权限（应该失败）
echo "Testing user permission:"
curl -s -X POST $URL \
  -H "Content-Type: application/json" \
  -H "uniIdToken: $USER_TOKEN" \
  -d '{"action":"deleteUser","userId":"user123"}' | jq .code
```

## 版本兼容性测试

### 测试API版本
```bash
#!/bin/bash

BASE_URL="https://your-cloud-function-url"

# 测试v1 API
curl -s -X POST $BASE_URL/v1 \
  -H "Content-Type: application/json" \
  -d '{"action":"test"}' | jq .

# 测试v2 API
curl -s -X POST $BASE_URL/v2 \
  -H "Content-Type: application/json" \
  -d '{"action":"test"}' | jq .

# 对比响应格式
diff <(curl -s -X POST $BASE_URL/v1 -H "Content-Type: application/json" -d '{"action":"test"}') \
     <(curl -s -X POST $BASE_URL/v2 -H "Content-Type: application/json" -d '{"action":"test"}')
```

## 相关文档

- [basic_usage.md](./basic_usage.md) - 基础用法
- [token_auth.md](./token_auth.md) - Token认证
- [advanced_testing.md](./advanced_testing.md) - 高级测试技巧
