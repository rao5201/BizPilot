# 上传到 GitHub 指南

## 准备工作

1. 确保已安装 Git
2. 确保已有 GitHub 账号

## 上传到新仓库

```bash
# 1. 进入项目目录
cd C:\Users\Lenovo\Desktop\缓冲区\BizPilot-temp

# 2. 初始化 Git 仓库（如果尚未初始化）
git init

# 3. 添加所有文件
git add .

# 4. 提交
git commit -m "Initial commit: BizPilot AI Landing Page"

# 5. 在 GitHub 创建新仓库（命名为 BizPilot）
# 然后执行以下命令（替换 YOUR_USERNAME 为您的 GitHub 用户名）

git remote add origin https://github.com/YOUR_USERNAME/BizPilot.git
git branch -M main
git push -u origin main
```

## 启用 GitHub Pages

1. 访问您的 GitHub 仓库
2. 进入 Settings（设置）
3. 左侧菜单选择 Pages
4. Source 选择 "Deploy from a branch"
5. Branch 选择 "main" 和 "/ (root)"
6. 点击 Save

## 访问网站

等待几分钟后，访问：`https://YOUR_USERNAME.github.io/BizPilot/`

## 如需更新代码

```bash
git add .
git commit -m "Update description"
git push
```

## 包含的文件结构

```
BizPilot-temp/
├── index.html           # 总宣传网站首页
├── README.md            # 项目说明
├── pages/
│   ├── register.html    # 用户注册页面
│   └── login.html       # 用户登录页面
├── prototype-mobile/    # 移动端原型
├── prototype-pc/         # PC端原型
└── bizpilot-app/         # Flutter App 源码
```
