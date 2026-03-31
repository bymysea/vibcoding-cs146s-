#!/bin/bash
# 一键推送CS146S到GitHub

# 请把下面的YOUR_TOKEN替换成你的GitHub Token
# 然后运行: ./push.sh

GITHUB_TOKEN="YOUR_TOKEN"
GITHUB_USER="bymysea"
REPO_NAME="cs146s-learning"

echo "正在推送到GitHub..."

# 配置认证
git config --global user.name "Kimi Claw"
git config --global user.email "kimi@openclaw.ai"

# 添加远程仓库（使用token认证）
git remote remove origin 2>/dev/null
git remote add origin "https://${GITHUB_USER}:${GITHUB_TOKEN}@github.com/${GITHUB_USER}/${REPO_NAME}.git"

# 推送
git push -u origin main --force

echo ""
echo "✅ 推送完成！"
echo ""
echo "启用GitHub Pages步骤："
echo "1. 打开: https://github.com/${GITHUB_USER}/${REPO_NAME}/settings/pages"
echo "2. Source → Deploy from a branch → main → / (root) → Save"
echo "3. 等待1-2分钟后访问: https://${GITHUB_USER}.github.io/${REPO_NAME}/"
