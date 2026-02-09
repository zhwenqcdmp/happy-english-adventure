#!/bin/bash

echo "=== 快乐英语探险队 - GitHub发布工具 ==="
echo ""
echo "请先完成以下步骤："
echo "1. 在GitHub上创建新仓库: https://github.com/new"
echo "2. 仓库名建议: happy-english-adventure"
echo "3. 创建后，GitHub会显示仓库地址，复制下来"
echo ""
read -p "按回车键继续..."

# 配置Git用户信息
echo ""
echo "配置Git用户信息..."
read -p "请输入你的GitHub用户名: " github_username
read -p "请输入你的GitHub邮箱: " github_email

git config --global user.name "$github_username"
git config --global user.email "$github_email"

echo ""
echo "✅ Git用户配置完成！"
echo "   用户名: $github_username"
echo "   邮箱: $github_email"

# 初始化Git仓库
echo ""
echo "初始化Git仓库..."
git init

# 添加文件
echo ""
echo "添加项目文件..."
git add 快乐英语探险队-完整20关版.html
git add 单词库与语法规则库.md
git add README.md
git add README_GITHUB.md
git add .gitignore
git add 家长端设计.md
git add 开发路线图与MVP计划.md
git add 智能体架构总览.md
git add 角色人设详细配置.md

# 提交
echo ""
echo "首次提交..."
git commit -m "🎉 初始版本：发布快乐英语探险队完整20关版

- ✅ 完成20个完整关卡
- ✅ 包含155个单词
- ✅ 家长端功能
- ✅ 完全离线可用
- ✅ 支持语音发音
- ✅ 游戏闯关系统"

echo ""
echo "✅ 首次提交完成！"
echo ""
echo "========================================"
echo "下一步：连接GitHub仓库"
echo "========================================"
echo ""
read -p "请输入GitHub仓库地址（例如: https://github.com/用户名/happy-english-adventure.git）: " repo_url

# 添加远程仓库
git remote add origin "$repo_url"
echo "✅ 远程仓库连接成功！"

# 推送
echo ""
echo "正在推送到GitHub..."
echo "（可能需要输入GitHub用户名和密码/token）"
git branch -M main
git push -u origin main

echo ""
echo "🎉 恭喜！项目已成功发布到GitHub！"
echo "🔗 仓库地址: $repo_url"
echo ""
echo "下一步："
echo "1. 访问你的GitHub仓库"
echo "2. 开启GitHub Pages（见下方说明）"
echo "3. 分享链接给大家使用"
