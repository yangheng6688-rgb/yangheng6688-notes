#!/bin/bash

# 杨恒的知识笔记 - 一键部署脚本

REPO_URL="https://github.com/yangheng6688-rgb/yangheng-notes.git"
SITE_DIR="$HOME/Sites/yangheng-notes"

echo "🚀 开始部署到 GitHub Pages..."
echo ""

cd "$SITE_DIR" || exit 1

# 检查是否已有远程仓库
if git remote -v | grep -q origin; then
    echo "✅ 远程仓库已配置"
    git remote set-url origin "$REPO_URL"
else
    echo "📡 添加远程仓库..."
    git remote add origin "$REPO_URL"
fi

# 重命名分支
git branch -M main 2>/dev/null

echo ""
echo "⚠️  需要 GitHub 认证"
echo ""
echo "请选择以下任一方式："
echo ""
echo "1️⃣  使用 GitHub CLI（推荐）:"
echo "   brew install gh"
echo "   gh auth login"
echo "   gh repo create yangheng-notes --public --source=. --push"
echo ""
echo "2️⃣  使用 HTTPS（需要 Personal Access Token）:"
echo "   git push -u origin main"
echo "   然后输入你的 GitHub 用户名和 Token"
echo ""
echo "3️⃣  使用 SSH（需要提前配置 SSH Key）:"
echo "   git remote set-url origin git@github.com:yangheng6688-rgb/yangheng-notes.git"
echo "   git push -u origin main"
echo ""
echo "4️⃣  手动在 GitHub 创建仓库后推送:"
echo "   1. 打开 https://github.com/new"
echo "   2. 创建仓库：yangheng-notes"
echo "   3. 然后执行：git push -u origin main"
echo ""

# 显示当前状态
echo "📊 当前 Git 状态:"
git status
echo ""
echo "📦 待提交的文件:"
git status --short
