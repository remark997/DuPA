#!/bin/bash

# GitHub 仓库部署脚本
# 使用方法: ./deploy.sh YOUR_USERNAME YOUR_REPO_NAME

if [ -z "$1" ] || [ -z "$2" ]; then
    echo "使用方法: ./deploy.sh YOUR_USERNAME YOUR_REPO_NAME"
    echo "示例: ./deploy.sh myusername dupont-quiz"
    exit 1
fi

USERNAME=$1
REPO_NAME=$2

echo "正在连接 GitHub 仓库..."
git remote remove origin 2>/dev/null
git remote add origin https://github.com/${USERNAME}/${REPO_NAME}.git

echo "正在推送代码到 GitHub..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ 代码已成功推送到 GitHub!"
    echo ""
    echo "下一步："
    echo "1. 访问 https://github.com/${USERNAME}/${REPO_NAME}/settings/pages"
    echo "2. 在 'Source' 部分选择 'Deploy from a branch'"
    echo "3. 选择分支 'main' 和文件夹 '/ (root)'"
    echo "4. 点击 'Save'"
    echo ""
    echo "您的网站将在几分钟后可用："
    echo "https://${USERNAME}.github.io/${REPO_NAME}/"
else
    echo ""
    echo "❌ 推送失败。请确保："
    echo "1. 您已经在 GitHub 上创建了仓库: ${REPO_NAME}"
    echo "2. 您有推送权限"
    echo "3. 您的 GitHub 凭据已正确配置"
fi

