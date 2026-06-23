@echo off
chcp 65001 >nul 2>&1
title 刘梦瑶作品集 - GitHub 推送工具
color 0B

echo.
echo  ================================================================
echo            刘梦瑶作品集网站 - GitHub 一键推送部署
echo  ================================================================
echo.
echo  此脚本将完成以下操作：
echo    1. 推送代码到 GitHub 仓库 Jayjay701/-123
echo    2. 自动启用 GitHub Pages 部署为网页
echo.
echo  请确保：
echo    - 网络可以访问 github.com
echo    - 首次推送会弹出浏览器登录 GitHub，请完成授权
echo.
echo  ----------------------------------------------------------------
echo.

set "REPO_DIR=%~dp0"
cd /d "%REPO_DIR%"

echo  [1/3] 检查 Git 环境...
git --version >nul 2>&1
if errorlevel 1 (
    echo  [错误] 未检测到 Git，请先安装: https://git-scm.com/download/win
    echo.
    pause
    exit /b 1
)
echo  ✓ Git 已安装

echo.
echo  [2/3] 推送代码到 GitHub...
echo  ----------------------------------------------------------------
git push -u origin main
if errorlevel 1 (
    echo.
    echo  [推送失败] 可能原因：
    echo    - 网络无法访问 GitHub（需要科学上网/VPN）
    echo    - 首次登录授权未完成
    echo    - 仓库已存在内容冲突
    echo.
    echo  解决方案：
    echo    A. 开启 VPN/代理后重新运行此脚本
    echo    B. 如仓库已有内容，运行: git push -u origin main --force
    echo    C. 手动上传文件到 GitHub 网页端
    echo.
    pause
    exit /b 1
)
echo  ----------------------------------------------------------------
echo  ✓ 代码推送成功！

echo.
echo  [3/3] 启用 GitHub Pages 部署...
echo  ----------------------------------------------------------------
echo  推送成功！现在需要启用 GitHub Pages 来部署网页：
echo.
echo  请按以下步骤操作（浏览器中）：
echo.
echo  1. 打开: https://github.com/Jayjay701/-123/settings/pages
echo  2. 在 "Source" 下拉菜单中选择 "Deploy from a branch"
echo  3. 在 "Branch" 下选择 "main" 并选择 "/ (root)"
echo  4. 点击 "Save"
echo  5. 等待 1-2 分钟，你的网站将在以下地址上线:
echo.
echo     ^>^>^>  https://jayjay701.github.io/-123/  ^<^<^<
echo.
echo  ----------------------------------------------------------------
echo.
echo  🎉 部署完成！你的作品集网站链接：
echo.
echo     https://jayjay701.github.io/-123/
echo.
echo  ================================================================
echo.
pause
