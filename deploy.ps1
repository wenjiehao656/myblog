#!/usr/bin/env pwsh

Write-Host "Building and deploying blog..." -ForegroundColor Green

$env:Path = [Environment]::GetEnvironmentVariable("Path","User") + ";" + [Environment]::GetEnvironmentVariable("Path","Machine")

# Build
Write-Host "[1/4] Building Hugo site..." -ForegroundColor Cyan
hugo --minify
if ($LASTEXITCODE -ne 0) { exit 1 }

# Configure Git
Write-Host "[2/4] Configuring Git..." -ForegroundColor Cyan
git config --global credential.helper wincred
$null = git remote remove origin 2>&1
git remote add origin https://github.com/wenjiehao656/myblog.git
git branch -M main
git add .
$null = git commit -m "Update blog" 2>&1

# Create gh-pages 
Write-Host "[3/4] Creating deployment branch..." -ForegroundColor Cyan
$null = git subtree split --prefix public -b gh-pages 2>&1

# Push
Write-Host "[4/4] Pushing to GitHub..." -ForegroundColor Cyan
git push -u origin main --force 2>&1
git push -u origin gh-pages --force 2>&1

Write-Host ""
Write-Host "SUCCESS" -ForegroundColor Green
Write-Host ""
Write-Host "Next:" -ForegroundColor Yellow
Write-Host "1. https://github.com/wenjiehao656/myblog/settings/pages"
Write-Host "2. Source: Deploy from a branch"
Write-Host "3. Branch: gh-pages / root"
Write-Host "4. Save"
Write-Host ""
Write-Host "Visit: https://wenjiehao656.github.io/myblog/" -ForegroundColor Green
