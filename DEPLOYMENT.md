# 部署指南

## 步骤 1: 在 GitHub 上创建新仓库

1. 访问 [GitHub](https://github.com) 并登录您的账户
2. 点击右上角的 "+" 按钮，选择 "New repository"
3. 填写仓库信息：
   - **Repository name**: 例如 `dupont-quiz` 或 `padbox`
   - **Description**: 可选，例如 "DuPont Analysis Quiz"
   - **Visibility**: 选择 Public（GitHub Pages 免费版需要公开仓库）或 Private
   - **不要**勾选 "Initialize this repository with a README"（我们已经有了）
4. 点击 "Create repository"

## 步骤 2: 连接本地仓库到 GitHub

在终端中运行以下命令（将 `YOUR_USERNAME` 和 `YOUR_REPO_NAME` 替换为您的实际信息）：

```bash
cd /Users/rek/Downloads/padbox
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
git push -u origin main
```

如果您的 GitHub 账户启用了双因素认证，您可能需要使用 Personal Access Token 而不是密码。

## 步骤 3: 启用 GitHub Pages

1. 在 GitHub 仓库页面，点击 "Settings"（设置）
2. 在左侧菜单中找到 "Pages" 选项
3. 在 "Source" 部分：
   - 选择 "Deploy from a branch"
   - Branch 选择 `main`
   - Folder 选择 `/ (root)`
4. 点击 "Save" 保存设置

## 步骤 4: 访问您的网站

GitHub Pages 部署通常需要几分钟时间。部署完成后，您的网站地址将是：

```
https://YOUR_USERNAME.github.io/YOUR_REPO_NAME/
```

您可以在仓库的 Settings > Pages 页面查看部署状态和网站地址。

## 后续更新

如果您修改了代码，只需提交并推送即可自动更新网站：

```bash
git add .
git commit -m "Update description"
git push
```

GitHub Pages 会自动重新部署您的网站。

