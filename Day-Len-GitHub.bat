@echo off
chcp 65001 >nul
title Day ma nguon len GitHub (giat-ui-ngoc-tri)
cd /d "%~dp0"
where git >nul 2>nul
if errorlevel 1 (
  echo [THONG BAO] May tinh chua cai Git. Dang mo trang tai file truc tiep len GitHub...
  start "" "https://github.com/ngocduy200199-max/giat-ui-ngoc-tri/upload/main"
  pause
  exit /b 0
)
echo Dang day toan bo Web & App v7.1.0 len https://github.com/ngocduy200199-max/giat-ui-ngoc-tri ...
git init
git branch -M main
git remote remove origin 2>nul
git remote add origin https://github.com/ngocduy200199-max/giat-ui-ngoc-tri.git
git add index.html manifest.json sw.js .nojekyll _headers vercel.json icons/
git commit -m "Deploy Tiem Giat Ui Ngoc Tri PWA v7.1.0"
git push -u origin main --force
echo.
echo [HOAN TAT] Web & App cua ban se cap nhat sau 30 giay tai:
echo https://ngocduy200199-max.github.io/giat-ui-ngoc-tri/
pause
