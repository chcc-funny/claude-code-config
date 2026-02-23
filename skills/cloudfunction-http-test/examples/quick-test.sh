#!/bin/bash

# 云函数HTTP快速测试脚本
# 使用方法: ./quick-test.sh <云函数URL> [token]

set -e

# 配置
URL="${1}"
TOKEN="${2:-}"

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 检查参数
if [ -z "$URL" ]; then
    echo -e "${RED}错误: 请提供云函数URL${NC}"
    echo "使用方法: $0 <云函数URL> [token]"
    echo "示例: $0 https://your-cloud-function-url"
    exit 1
fi

echo -e "${YELLOW}=== 云函数HTTP测试 ===${NC}"
echo "URL: $URL"
if [ -n "$TOKEN" ]; then
    echo "Token: ${TOKEN:0:20}..."
fi
echo ""

# 构建基础curl命令
build_curl_cmd() {
    local data="$1"
    local cmd="curl -s -X POST $URL -H 'Content-Type: application/json'"

    if [ -n "$TOKEN" ]; then
        cmd="$cmd -H 'uniIdToken: $TOKEN'"
    fi

    cmd="$cmd -d '$data'"
    echo "$cmd"
}

# 执行测试
run_test() {
    local name="$1"
    local data="$2"

    echo -e "${YELLOW}测试: $name${NC}"

    if [ -n "$TOKEN" ]; then
        response=$(curl -s -X POST $URL \
          -H "Content-Type: application/json" \
          -H "uniIdToken: $TOKEN" \
          -d "$data")
    else
        response=$(curl -s -X POST $URL \
          -H "Content-Type: application/json" \
          -d "$data")
    fi

    # 检查是否是有效的JSON
    if echo "$response" | jq . > /dev/null 2>&1; then
        code=$(echo "$response" | jq -r '.code // "N/A"')
        message=$(echo "$response" | jq -r '.message // "N/A"')

        if [ "$code" == "0" ]; then
            echo -e "${GREEN}✓ 成功${NC}"
        else
            echo -e "${RED}✗ 失败${NC}"
        fi

        echo "  Code: $code"
        echo "  Message: $message"

        # 如果有data字段，显示摘要
        if echo "$response" | jq -e '.data' > /dev/null 2>&1; then
            data_type=$(echo "$response" | jq -r '.data | type')
            if [ "$data_type" == "array" ]; then
                count=$(echo "$response" | jq '.data | length')
                echo "  Data: Array($count items)"
            elif [ "$data_type" == "object" ]; then
                echo "  Data: Object"
            else
                echo "  Data: $data_type"
            fi
        fi

        # 保存完整响应（可选）
        # echo "$response" | jq . > "response_$(date +%s).json"
    else
        echo -e "${RED}✗ 无效的JSON响应${NC}"
        echo "$response"
    fi

    echo ""
}

# 基础连通性测试
echo -e "${YELLOW}>>> 步骤1: 连通性测试${NC}"
run_test "Ping" '{"action":"ping"}'

# 如果ping测试失败，询问是否继续
if [ $? -ne 0 ]; then
    read -p "连通性测试失败，是否继续其他测试? (y/n) " continue
    if [ "$continue" != "y" ]; then
        exit 1
    fi
fi

# 功能测试
echo -e "${YELLOW}>>> 步骤2: 功能测试${NC}"
run_test "获取列表" '{"action":"getList","page":1,"pageSize":10}'
run_test "查询详情" '{"action":"getDetail","id":"123"}'

# 参数验证测试
echo -e "${YELLOW}>>> 步骤3: 参数验证测试${NC}"
run_test "空参数" '{"action":"getDetail","id":""}'
run_test "无效action" '{"action":"invalid_action"}'

# 完成
echo -e "${GREEN}=== 测试完成 ===${NC}"
echo ""
echo "提示："
echo "  - 如果需要查看完整响应，可以添加 | jq . 到curl命令"
echo "  - 如果需要保存响应，可以添加 -o response.json"
echo "  - 更多测试场景请参考 references/ 目录下的文档"
