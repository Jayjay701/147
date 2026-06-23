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
echo    2. GitHub Actions 自动部署为网页
echo.
echo  请确保：
echo    - 网络可以访问 github.com（如需请开 VPN/代理）
echo    - 首次推送会弹出浏览器登录 GitHub，请完成授权
echo.
echo  ----------------------------------------------------------------
echo.

set "REPO_DIR=%~dp0"
cd /d "%REPO_DIR%"

echo  [1/4] 检查 Git 环境...
git --version >nul 2>&1
if errorlevel 1 (
    echo  [错误] 未检测到 Git，请先安装: https://git-scm.com/download/win
    echo.
    pause
    exit /b 1
)
echo  ✓ Git 已安装

echo.
echo  [2/4] 检查远程仓库配置...
git remote get-url origin >nul 2>&1
if errorlevel 1 (
    echo  添加远程仓库...
    git remote add origin https://github.com/Jayjay701/-123.git
)
echo  ✓ 远程仓库: https://github.com/Jayjay701/-123.git

echo.
echo  [3/4] 推送代码到 GitHub...
echo  ----------------------------------------------------------------
echo  （首次推送会弹出浏览器，请登录 GitHub 完成授权）
echo.
git push -u origin main
if errorlevel 1 (
    echo.
    echo  ================================================================
    echo  [推送失败] 可能原因及解决方案：
    echo  ================================================================
    echo.
    echo  原因A: 网络无法访问 GitHub
    echo    解决: 开启 VPN/代理后重新运行此脚本
    echo    或配置 git 代理 (以 Clash 7890 端口为例):
    echo      git config --global http.proxy http://127.0.0.1:7890
    echo      git config --global https.proxy http://127.0.0.1:7890
    echo    推送完成后可取消代理:
    echo      git config --global --unset http.proxy
    echo      git config --global --unset https.proxy
    echo.
    echo  原因B: 仓库已存在内容冲突
    echo    解决: 强制推送覆盖远程仓库
    echo      git push -u origin main --force
    echo.
    echo  原因C: 登录授权未完成
    echo    解决: 重新运行脚本，完成浏览器授权
    echo.
    pause
    exit /b 1
)
echo  ----------------------------------------------------------------
echo  ✓ 代码推送成功！

echo.
echo  [4/4] 启用 GitHub Pages 自动部署...
echo  ----------------------------------------------------------------
echo  代码已推送！仓库内含 GitHub Actions 工作流，推送后会自动部署。
echo.
echo  请按以下步骤在浏览器中确认 Pages 设置：
echo.
echo  1. 打开: https://github.com/Jayjay701/-123/settings/pages
echo  2. "Build and deployment" -> "Source" 选择 "GitHub Actions"
echo  3. 保存后，推送时已自动触发部署
echo  4. 查看部署进度: https://github.com/Jayjay701/-123/actions
echo  5. 等待 1-2 分钟，网站将在以下地址上线:
echo.
echo     ^>^>^>  https://jayjay701.github.io/-123/  ^<^<^<
echo.
echo  ----------------------------------------------------------------
echo.
echo  ================================================================
echo  🎉 部署完成！你的作品集网站链接：
echo.
echo     https://jayjay701.github.io/-123/
echo.
echo  ================================================================
echo.
pause
