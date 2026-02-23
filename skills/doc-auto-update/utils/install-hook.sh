#!/bin/bash

# doc-auto-update skill - Git hook 安装脚本
# 用法: bash ~/.claude/skills/doc-auto-update/utils/install-hook.sh

# 检查当前目录是否是 git 仓库
if [ ! -d ".git" ]; then
    echo "❌ 错误: 当前目录不是 Git 仓库"
    echo "请在项目根目录运行此脚本"
    exit 1
fi

# 检查是否已存在 post-commit hook
HOOK_FILE=".git/hooks/post-commit"
TEMPLATE_FILE="$HOME/.claude/skills/doc-auto-update/hooks/post-commit.template"

if [ -f "$HOOK_FILE" ]; then
    echo "⚠️  警告: post-commit hook 已存在"
    echo ""
    echo "当前 hook 内容:"
    echo "----------------------------------------"
    cat "$HOOK_FILE"
    echo "----------------------------------------"
    echo ""
    read -p "是否覆盖现有 hook? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "❌ 已取消安装"
        exit 0
    fi
fi

# 复制 hook 模板
cp "$TEMPLATE_FILE" "$HOOK_FILE"

# 添加执行权限
chmod +x "$HOOK_FILE"

echo "✅ doc-auto-update hook 安装成功!"
echo ""
echo "📝 现在每次提交后都会自动触发文档更新分析"
echo ""
echo "测试方法:"
echo "  1. 修改一些代码"
echo "  2. git add ."
echo "  3. git commit -m 'test'"
echo "  4. 等待 Claude Code 分析结果"
echo ""
echo "如需卸载:"
echo "  rm .git/hooks/post-commit"
