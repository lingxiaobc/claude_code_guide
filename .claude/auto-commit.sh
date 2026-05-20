#!/bin/bash
# 自动提交 .claude 目录和 CLAUDE.md 的变更

cd "$(dirname "$0")/../.."

# 检查是否有需要提交的内容
if git diff --cached --quiet; then
    exit 0
fi

# 获取修改的文件列表
changed_files=$(git diff --cached --name-only | head -5)

# 生成 commit message
if [[ "$changed_files" == *".claude/skills/"* ]]; then
    if [[ "$changed_files" == *"SKILL.md"* ]]; then
        msg="优化技能配置：$(echo "$changed_files" | tr '\n' ' ' | sed 's/.claude\/skills\///g' | sed 's/\/SKILL.md//g' | sed 's/^ *//;s/ *$//')"
    else
        msg="更新 .claude 技能配置"
    fi
elif [[ "$changed_files" == *".claude/agents/"* ]]; then
    msg="更新子代理配置"
elif [[ "$changed_files" == *"CLAUDE.md"* ]]; then
    msg="优化项目配置文档"
else
    msg="更新 .claude 配置"
fi

# 提交
git commit -m "$msg"

echo "已自动提交: $msg"
