# 杨恒的知识笔记 - 部署指南

## 📋 第一步：在 GitHub 创建仓库

1. 打开 https://github.com/new
2. 填写以下信息：
   - **Repository name**: `yangheng-notes`
   - **Description**: 杨恒的知识笔记 - 记录思考，分享感悟
   - **Visibility**: ✅ Public（公开）
   - ❌ 不要勾选 "Add a README file"
   - ❌ 不要勾选 ".gitignore"
   - ❌ 不要选择 License
3. 点击 **"Create repository"**

## 📤 第二步：推送代码到 GitHub

创建好仓库后，在终端执行以下命令：

```bash
cd ~/Sites/yangheng-notes

# 添加 GitHub 远程仓库（替换 YOUR_USERNAME 为你的 GitHub 用户名）
git remote add origin https://github.com/YOUR_USERNAME/yangheng-notes.git

# 重命名分支为 main
git branch -M main

# 推送到 GitHub
git push -u origin main
```

**注意：** 把 `YOUR_USERNAME` 替换成你实际的 GitHub 用户名！

## 🚀 第三步：启用 GitHub Pages

1. 进入你的仓库页面：`https://github.com/YOUR_USERNAME/yangheng-notes`
2. 点击 **Settings**（设置）
3. 左侧菜单找到 **Pages**
4. 在 **Build and deployment** 部分：
   - Source: 选择 **Deploy from a branch**
   - Branch: 选择 **main**，文件夹选择 **/ (root)**
   - 点击 **Save**

## ⏳ 第四步：等待部署

GitHub 会在 1-2 分钟内完成部署，你的网站就会在：

```
https://YOUR_USERNAME.github.io/yangheng-notes/
```

## 🔄 后续更新

每次修改网站内容后：

```bash
cd ~/Sites/yangheng-notes

# 添加修改
git add .

# 提交
git commit -m "更新内容描述"

# 推送
git push
```

GitHub Pages 会自动重新构建和部署，通常 1-2 分钟后生效。

## ✍️ 添加新笔记

在 `notes` 文件夹下创建新的 `.md` 文件：

```bash
cd ~/Sites/yangheng-notes

# 创建新笔记
cat > notes/$(date +%Y-%m-%d)-my-thought.md << 'EOF'
# 今天的思考

**日期：** $(date +%Y 年 %m 月 %d 日)

---

今天想到了...

EOF

# 提交推送
git add .
git commit -m "新增笔记"
git push
```

## 🎨 自定义配置

网站配置文件在：`~/Sites/yangheng-notes/.vitepress/config.js`

可以修改：
- 网站标题
- 描述
- 导航菜单
- 社交链接
- 页脚信息等

---

**需要帮助？** 随时问我！
