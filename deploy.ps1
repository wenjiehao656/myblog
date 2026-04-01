# GitHub Pages 自动部署脚本
# 使用方法：在 PowerShell 中运行此脚本

# 配置信息
$GITHUB_USERNAME = "wenjiehao656"
$REPO_NAME = "myblog"
$GITHUB_EMAIL = "3525710986@qq.com"
$BLOG_DIR = "d:\python\衍生品定价\博客\myblog"

Write-Host "========================================" -ForegroundColor Green
Write-Host "Hugo Blog GitHub Pages 部署脚本" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# 步骤 1：进入博客目录
Write-Host "[1/6] 进入博客目录..." -ForegroundColor Cyan
cd $BLOG_DIR

# 步骤 2：构建网站
Write-Host "[2/6] 构建网站..." -ForegroundColor Cyan
$env:Path = [Environment]::GetEnvironmentVariable("Path","User") + ";" + [Environment]::GetEnvironmentVariable("Path","Machine")
hugo --minify
if ($LASTEXITCODE -ne 0) {
    Write-Host "构建失败！" -ForegroundColor Red
    exit 1
}

# 步骤 3：配置 Git 远程仓库
Write-Host "[3/6] 配置 Git 远程仓库..." -ForegroundColor Cyan
$REMOTE_URL = "https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
git remote remove origin 2>$null
git remote add origin $REMOTE_URL

# 步骤 4：配置主分支（源代码分支）
Write-Host "[4/6] 配置主分支..." -ForegroundColor Cyan
git branch -M main
git add .
git commit -m "Update blog content" --allow-empty

# 步骤 5：初始化 gh-pages 分支（用于发布）
Write-Host "[5/6] 准备 GitHub Pages 分支..." -ForegroundColor Cyan
git subtree split --prefix public -b gh-pages 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host "创建 gh-pages 分支..." -ForegroundColor Yellow
}

# 步骤 6：推送代码
Write-Host "[6/6] 推送代码到 GitHub..." -ForegroundColor Cyan
Write-Host "注意：如果是首次推送，浏览器会弹出 GitHub 登录窗口" -ForegroundColor Yellow
Write-Host "推送源代码..." -ForegroundColor Cyan
git push -u origin main
Write-Host "推送发布内容到 gh-pages..." -ForegroundColor Cyan
git push -u origin gh-pages

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "✓ 部署完成！" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "后续步骤：" -ForegroundColor Cyan
Write-Host "1. 访问 https://github.com/$GITHUB_USERNAME/$REPO_NAME/settings/pages"
Write-Host "2. 在 'Build and deployment' 下"
Write-Host "   - Source 选择 'Deploy from a branch'"
Write-Host "   - Branch 选择 'gh-pages' 分支，'/ (root)' 目录"
Write-Host "3. 点击 Save"
Write-Host "4. 等待几分钟..."
Write-Host ""
Write-Host "✓ 你的博客将发布在：https://$GITHUB_USERNAME.github.io/$REPO_NAME/" -ForegroundColor Green
Write-Host ""
Write-Host "每次更新博客，只需运行此脚本即可自动部署" -ForegroundColor Yellow
