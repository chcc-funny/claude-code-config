#!/bin/bash

# doc-auto-update skill - 手动分析提交
# 用法:
#   analyze-commit.sh           # 分析最新提交
#   analyze-commit.sh <hash>    # 分析指定提交
#   analyze-commit.sh -n 5      # 分析最近 5 次提交

SKILL_NAME="doc-auto-update"

# 检查是否在 git 仓库中
if [ ! -d ".git" ]; then
    echo "❌ 错误: 当前目录不是 Git 仓库"
    exit 1
fi

# 解析参数
if [ "$1" = "-n" ]; then
    # 分析最近 N 次提交
    COUNT=$2
    if [ -z "$COUNT" ]; then
        echo "❌ 错误: 请指定提交数量"
        echo "用法: $0 -n <数量>"
        exit 1
    fi
    claude "请使用 ${SKILL_NAME} skill 分析最近 ${COUNT} 次提交,汇总需要更新的文档"
elif [ -z "$1" ]; then
    # 分析最新提交
    COMMIT_HASH=$(git rev-parse HEAD)
    claude "请使用 ${SKILL_NAME} skill 分析最新的提交 ${COMMIT_HASH}"
else
    # 分析指定提交
    COMMIT_HASH=$1
    # 验证提交 hash 是否有效
    if ! git rev-parse --verify "$COMMIT_HASH" &>/dev/null; then
        echo "❌ 错误: 无效的提交 hash: $COMMIT_HASH"
        exit 1
    fi
    claude "请使用 ${SKILL_NAME} skill 分析提交 ${COMMIT_HASH}"
fi
