#!/bin/bash
# 推送到GitHub的脚本

echo "=== CS146S 学习页面 GitHub 推送脚本 ==="
echo ""

# 检查是否在正确的目录
cd "$(dirname "$0")"

# 设置远程仓库（替换为你的GitHub用户名）
GITHUB_USER="bymysea"
REPO_NAME="cs146s-learning"

echo "1. 添加远程仓库..."
git remote add origin "https://github.com/$GITHUB_USER/$REPO_NAME.git" 2>/dev/null || git remote set-url origin "https://github.com/$GITHUB_USER/$REPO_NAME.git"

echo "2. 创建并切换到 main 分支..."
git branch -M main

echo ""
echo "3. 现在需要推送到GitHub，请运行："
echo "   git push -u origin main"
echo ""
echo "如果提示认证失败，请先创建GitHub仓库："
echo "   访问: https://github.com/new"
echo "   仓库名: cs146s-learning"
echo "   勾选 'Add a README file' (可选)"
echo ""
echo "然后重新运行: git push -u origin main"
