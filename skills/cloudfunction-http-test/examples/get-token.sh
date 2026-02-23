#!/bin/bash

# 从浏览器localStorage获取token的辅助脚本
# 使用方法: ./get-token.sh

echo "=== 获取uniCloud Token ==="
echo ""
echo "请按照以下步骤操作："
echo ""
echo "1. 打开你的uniapp应用网页"
echo "2. 按 F12 打开浏览器开发者工具"
echo "3. 切换到 Console（控制台）标签"
echo "4. 复制并执行以下命令："
echo ""
echo "   localStorage.getItem('uniIdToken')"
echo ""
echo "5. 复制输出的token字符串（不包括引号）"
echo ""

read -p "请粘贴你的token（按Enter结束）: " token

if [ -z "$token" ]; then
    echo "错误: Token不能为空"
    exit 1
fi

# 去除可能的引号
token=$(echo "$token" | sed 's/"//g' | tr -d "'" | tr -d '\n')

# 保存token
echo "$token" > .token
chmod 600 .token

echo ""
echo "✓ Token已保存到 .token 文件"
echo ""
echo "现在你可以使用以下方式测试云函数："
echo ""
echo "方法1: 使用quick-test.sh"
echo "  ./quick-test.sh https://your-url \$(cat .token)"
echo ""
echo "方法2: 直接使用curl"
echo "  TOKEN=\$(cat .token)"
echo "  curl -X POST https://your-url \\"
echo "    -H 'Content-Type: application/json' \\"
echo "    -H \"uniIdToken: \$TOKEN\" \\"
echo "    -d '{\"action\":\"test\"}'"
echo ""
echo "提示: .token文件已添加到.gitignore，不会被提交到版本控制"

# 创建.gitignore（如果不存在）
if [ ! -f .gitignore ]; then
    echo ".token" > .gitignore
    echo "✓ 已创建 .gitignore 文件"
elif ! grep -q "^\.token$" .gitignore; then
    echo ".token" >> .gitignore
    echo "✓ 已将 .token 添加到 .gitignore"
fi

# 验证token长度（简单检查）
token_length=${#token}
if [ $token_length -lt 20 ]; then
    echo ""
    echo "⚠️  警告: Token长度似乎太短（$token_length字符），请确认是否正确"
fi
