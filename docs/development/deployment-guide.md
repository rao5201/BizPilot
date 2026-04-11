# BizPilot AI 部署指南

## 概述

本文档描述 BizPilot AI 应用的完整部署流程，包括 Flutter Web 部署到 Firebase/Vercel、Android AAB/APK 打包、iOS IPA 打包以及 Supabase 后端配置。

---

## 1. 部署前准备

### 1.1 环境要求

| 环境项 | 版本要求 |
|--------|----------|
| Flutter SDK | 3.19+ |
| Dart SDK | 3.3+ |
| Node.js | 18+ (用于 Supabase CLI) |
| Xcode | 15+ (用于 iOS 开发) |
| Android Studio | 2024.1+ |
| Java JDK | 17+ |

### 1.2 安装必要工具

```bash
# 安装 Flutter (如果尚未安装)
# https://docs.flutter.dev/get-started/install

# 安装 Firebase CLI
npm install -g firebase-tools

# 安装 Supabase CLI
npm install -g supabase

# 登录 Firebase
firebase login

# 登录 Supabase
supabase login
```

### 1.3 配置环境变量

创建 `.env` 文件：

```bash
# Supabase 配置
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=your-anon-key
SUPABASE_SERVICE_KEY=your-service-key

# AI 配置
OPENAI_API_KEY=your-openai-api-key
```

---

## 2. Flutter Web 部署

### 2.1 部署到 Firebase Hosting

#### 步骤 1: 创建 Firebase 项目

```bash
# 在 Firebase Console 创建项目
# https://console.firebase.google.com/

# 或者使用 CLI 创建
firebase projects:create bizpilot-ai
firebase use bizpilot-ai
```

#### 步骤 2: 初始化 Firebase Hosting

```bash
# 进入项目目录
cd bizpilot-app

# 初始化 Firebase
firebase init hosting

# 选择以下选项:
# ? What do you want to use as your public directory? build/web
# ? Configure as a single-page app? Yes
# ? Set up automatic builds and deploys with GitHub? No
# ? File build/web/index.html already exists. Overwrite? No
```

#### 步骤 3: 创建 Firebase 配置文件

```json
// firebase.json
{
  "hosting": {
    "public": "build/web",
    "ignore": [
      "firebase.json",
      "**/.*",
      "**/node_modules/**"
    ],
    "rewrites": [
      {
        "source": "**",
        "destination": "/index.html"
      }
    ],
    "headers": [
      {
        "source": "**/*.@(js|css)",
        "headers": [
          {
            "key": "Cache-Control",
            "value": "max-age=31536000"
          }
        ]
      },
      {
        "source": "**/*.@(png|jpg|jpeg|gif|svg|ico|woff|woff2)",
        "headers": [
          {
            "key": "Cache-Control",
            "value": "max-age=604800"
          }
        ]
      }
    ]
  }
}
```

#### 步骤 4: 构建并部署

```bash
# 构建 Web 版本
flutter build web --release

# 部署到 Firebase Hosting
firebase deploy --only hosting

# 或者部署到指定频道
firebase hosting:channel:deploy preview
```

#### 部署输出

```
=== Deploying to 'bizpilot-ai'...

i  deploying hosting
i  hosting[bizpilot-ai]: beginning deploy...
i  hosting[bizpilot-ai]: found 42 static files to upload
i  hosting[bizpilot-ai]: file upload complete
i  hosting: creating release-1/e2b4c5d...

✔  Deploy complete!

Project Console: https://console.firebase.google.com/project/bizpilot-ai/overview
Hosting URL: https://bizpilot-ai.web.app
```

### 2.2 部署到 Vercel

#### 步骤 1: 安装 Vercel CLI

```bash
npm install -g vercel
```

#### 步骤 2: 部署

```bash
# 进入 Flutter Web 构建目录
cd bizpilot-app/build/web

# 部署
vercel

# 回答提示:
# ? Set up and deploy? [Y/n] Y
# ? Which scope? your-username
# ? Link to existing project? [y/N] N
# ? What's your project's name? bizpilot-ai
# ? In which directory is your code located? ./
```

#### 步骤 3: 配置 vercel.json

```json
// vercel.json
{
  "version": 2,
  "builds": [
    {
      "src": "**/*",
      "use": "@vercel/static"
    }
  ],
  "routes": [
    {
      "src": "/(.*)",
      "dest": "/index.html"
    }
  ],
  "headers": [
    {
      "source": "/(.*)",
      "headers": [
        {
          "key": "X-Content-Type-Options",
          "value": "nosniff"
        },
        {
          "key": "X-Frame-Options",
          "value": "DENY"
        },
        {
          "key": "X-XSS-Protection",
          "value": "1; mode=block"
        }
      ]
    }
  ]
}
```

### 2.3 Web 构建配置

```yaml
# web/index.html 修改
<!DOCTYPE html>
<html>
<head>
  <base href="/">
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="description" content="BizPilot AI - 智能业务管理平台">
  <meta name="theme-color" content="#2563EB">
  <title>BizPilot AI</title>
  
  <!-- PWA 配置 -->
  <link rel="manifest" href="manifest.json">
  <link rel="apple-touch-icon" href="icons/Icon-192.png">
  
  <!-- Open Graph -->
  <meta property="og:title" content="BizPilot AI">
  <meta property="og:description" content="智能业务管理平台">
  <meta property="og:type" content="website">
</head>
<body>
  <script src="flutter.js" defer></script>
</body>
</html>
```

---

## 3. Flutter Android 打包

### 3.1 配置 Android 项目

#### 设置签名密钥

```bash
# 创建密钥库
keytool -genkey -v -keystore bizpilot-app.jks -keyalg RSA -keysize 2048 -validity 10000 -alias bizpilot

# 密钥信息填写:
# Enter keystore password: ****
# What is your first and last name? CN=BizPilot
# What is the name of your organizational unit? Development
# What is the name of your organization? BizPilot Inc
# What is the name of your City? Shanghai
# What is the name of your State? Shanghai
# What is the name of your Country? CN
```

#### 配置 gradle.properties

```properties
# android/gradle.properties

# 项目配置
org.gradle.jvmargs=-Xmx4G
android.useAndroidX=true
android.enableJetifier=true

# 签名配置
KEYSTORE_FILE=../bizpilot-app.jks
KEYSTORE_PASSWORD=your-keystore-password
KEY_ALIAS=bizpilot
KEY_PASSWORD=your-key-password
```

#### 配置 app/build.gradle

```groovy
// android/app/build.gradle

def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('gradle.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}

android {
    namespace "com.bizpilot.app"
    compileSdk 34

    defaultConfig {
        applicationId "com.bizpilot.app"
        minSdk 21
        targetSdk 34
        versionCode 1
        versionName "1.0.0"
        
        // 支持 WebView
        multiDexEnabled true
    }

    signingConfigs {
        release {
            storeFile file(keystoreProperties['KEYSTORE_FILE'])
            storePassword keystoreProperties['KEYSTORE_PASSWORD']
            keyAlias keystoreProperties['KEY_ALIAS']
            keyPassword keystoreProperties['KEY_PASSWORD']
        }
        debug {
            storeFile file(keystoreProperties['KEYSTORE_FILE'])
            storePassword keystoreProperties['KEYSTORE_PASSWORD']
            keyAlias keystoreProperties['KEY_ALIAS']
            keyPassword keystoreProperties['KEY_PASSWORD']
        }
    }

    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            shrinkResources true
            proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
        }
        debug {
            signingConfig signingConfigs.debug
            applicationIdSuffix ".debug"
        }
    }

    compileOptions {
        sourceCompatibility JavaVersion.VERSION_17
        targetCompatibility JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = '17'
    }
}

flutter {
    source '../..'
}
```

### 3.2 构建 APK

```bash
# 进入项目目录
cd bizpilot-app

# 清理并获取依赖
flutter clean
flutter pub get

# 构建 Debug APK
flutter build apk --debug

# 构建 Release APK
flutter build apk --release

# APK 输出位置
# build/app/outputs/flutter-apk/app-release.apk
```

### 3.3 构建 AAB (App Bundle)

```bash
# 构建 Release AAB (用于 Google Play)
flutter build appbundle --release

# 构建 Debug AAB
flutter build appbundle --debug

# AAB 输出位置
# build/app/outputs/bundle/release/app-release.aab
```

### 3.4 配置 ProGuard

```properties
// android/app/proguard-rules.pro

# Flutter
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Supabase
-keep class io.supabase.** { *; }
-dontwarn io.supabase.**

# Keep JSON models
-keep class com.bizpilot.app.data.models.** { *; }

# 移除日志
-assumenosideeffects class android.util.Log {
    public static *** d(...);
    public static *** v(...);
    public static *** i(...);
}
```

---

## 4. Flutter iOS 打包

### 4.1 配置 iOS 项目

#### 配置 Xcode 项目

1. 打开 `ios/Runner.xcworkspace` (不是 .xcodeproj)
2. 选择 Runner > Signing & Capabilities
3. 配置 Team 和 Bundle Identifier
4. 启用 Automatic signing 或手动配置

#### 配置 Info.plist

```xml
<!-- ios/Runner/Info.plist -->

<key>CFBundleDisplayName</key>
<string>BizPilot AI</string>

<key>CFBundleShortVersionString</key>
<string>1.0.0</string>

<key>CFBundleVersion</key>
<string>1</string>

<key>UILaunchStoryboardName</key>
<string>LaunchScreen</string>

<!-- 权限配置 -->
<key>NSCameraUsageDescription</key>
<string>需要使用相机来扫描文档</string>

<key>NSPhotoLibraryUsageDescription</key>
<string>需要访问相册来上传图片</string>

<key>NSLocationWhenInUseUsageDescription</key>
<string>需要获取位置信息</string>

<!-- 支持的方向 -->
<key>UISupportedInterfaceOrientations</key>
<array>
    <string>UIInterfaceOrientationPortrait</string>
</array>

<key>UISupportedInterfaceOrientations~ipad</key>
<array>
    <string>UIInterfaceOrientationPortrait</string>
    <string>UIInterfaceOrientationPortraitUpsideDown</string>
    <string>UIInterfaceOrientationLandscapeLeft</string>
    <string>UIInterfaceOrientationLandscapeRight</string>
</array>
```

### 4.2 配置代码签名

#### 创建 Export Options Plist

```xml
<!-- ios/ExportOptions.plist -->

<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>method</key>
    <string>app-store</string>
    <key>teamID</key>
    <string>YOUR_TEAM_ID</string>
    <key>signingStyle</key>
    <string>automatic</string>
    <key>stripSwiftSymbols</key>
    <true/>
    <key>uploadBitcode</key>
    <true/>
</dict>
</plist>
```

### 4.3 构建 iOS

#### 构建 Debug 版本

```bash
# 进入 iOS 目录
cd bizpilot-app/ios

# 获取 CocoaPods 依赖
pod install

# 返回项目根目录
cd ..

# 构建 Debug 版本
flutter build ios --debug

# 或者使用 xcodebuild
cd ios
xcodebuild -workspace Runner.xcworkspace \
  -scheme Runner \
  -configuration Debug \
  -destination 'platform=iOS Simulator,name=iPhone 15 Pro' \
  build
```

#### 构建 Release 版本

```bash
# 构建 Release 版本 (需要在 Mac 上执行)
flutter build ios --release

# 或使用 xcodebuild
xcodebuild -workspace Runner.xcworkspace \
  -scheme Runner \
  -configuration Release \
  -archivePath build/Runner.xcarchive \
  archive

# 导出 IPA
xcodebuild -exportArchive \
  -archivePath build/Runner.xcarchive \
  -exportOptionsPlist ExportOptions.plist \
  -exportPath build/ipa
```

### 4.4 上传到 App Store

#### 使用 Transporter 上传

1. 下载 Transporter App: https://apps.apple.com/app/transporter/id1450874784
2. 登录 Apple ID
3. 上传 IPA 文件
4. 等待处理完成

#### 使用命令行上传

```bash
# 安装 altool
# 需要先安装 Xcode Command Line Tools

# 上传 IPA
xcrun altool --upload-app \
  -type ios \
  -file build/ipa/Runner.ipa \
  -username "your-email@apple.com" \
  -password "app-specific-password"
```

---

## 5. Supabase 项目配置

### 5.1 创建 Supabase 项目

```bash
# 使用 Supabase CLI 创建本地项目
supabase init

# 在 Supabase Dashboard 创建远程项目
# https://app.supabase.com

# 链接本地项目到远程
supabase link --project-ref your-project-ref
```

### 5.2 配置数据库

#### 迁移文件结构

```
supabase/
├── config.toml              # 配置文件
└── migrations/
    └── 20260407000001_initial_schema.sql
```

#### 初始迁移脚本

```sql
-- supabase/migrations/20260407000001_initial_schema.sql

-- 启用扩展
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 用户表
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    email VARCHAR(255) NOT NULL UNIQUE,
    name VARCHAR(100),
    avatar_url VARCHAR(500),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 项目表
CREATE TABLE IF NOT EXISTS projects (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    status VARCHAR(50) NOT NULL DEFAULT 'planning',
    priority VARCHAR(20) NOT NULL DEFAULT 'medium',
    progress INTEGER NOT NULL DEFAULT 0,
    due_date DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 任务表
CREATE TABLE IF NOT EXISTS tasks (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    project_id UUID NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
    title VARCHAR(500) NOT NULL,
    is_completed BOOLEAN NOT NULL DEFAULT FALSE,
    due_date DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 收入表
CREATE TABLE IF NOT EXISTS revenues (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    amount DECIMAL(15, 2) NOT NULL,
    type VARCHAR(50) NOT NULL,
    recorded_at DATE NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- AI 对话表
CREATE TABLE IFNOT EXISTS ai_conversations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    messages JSONB NOT NULL DEFAULT '[]',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 启用 RLS
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE tasks ENABLE ROW LEVEL SECURITY;
ALTER TABLE revenues ENABLE ROW LEVEL SECURITY;
ALTER TABLE ai_conversations ENABLE ROW LEVEL SECURITY;

-- 创建 RLS 策略
-- (详见 database-schema.md)
```

#### 应用迁移

```bash
# 应用迁移到本地
supabase db push

# 应用迁移到远程
supabase db push --db-url postgresql://postgres:[YOUR-PASSWORD]@db.[YOUR-PROJECT-REF].supabase.co:5432/postgres
```

### 5.3 配置边缘函数

```bash
# 创建 AI Chat 边缘函数
supabase functions new ai-chat
```

```typescript
// supabase/functions/ai-chat/index.ts

import { serve } from "https://deno.land/std@0.177.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
};

serve(async (req) => {
  // 处理 CORS 预检请求
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  try {
    // 获取请求数据
    const { message, history } = await req.json();
    const authHeader = req.headers.get("Authorization");

    if (!authHeader) {
      throw new Error("Missing authorization header");
    }

    // 创建 Supabase 客户端
    const supabaseClient = createClient(
      Deno.env.get("SUPABASE_URL") ?? "",
      Deno.env.get("SUPABASE_ANON_KEY") ?? "",
      { global: { headers: { Authorization: authHeader } } }
    );

    // 验证用户
    const {
      data: { user },
    } = await supabaseClient.auth.getUser();

    if (!user) {
      throw new Error("User not found");
    }

    // 调用 OpenAI API
    const openAIResponse = await fetch(
      "https://api.openai.com/v1/chat/completions",
      {
        method: "POST",
        headers: {
          Authorization: `Bearer ${Deno.env.get("OPENAI_API_KEY")}`,
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          model: "gpt-4-turbo-preview",
          messages: [
            {
              role: "system",
              content:
                "你是 BizPilot AI 智能助手，专门帮助用户管理业务数据和分析趋势。",
            },
            ...history,
            { role: "user", content: message },
          ],
          max_tokens: 1000,
        }),
      }
    );

    const openAIData = await openAIResponse.json();
    const assistantMessage = openAIData.choices[0]?.message?.content || "";

    // 保存对话历史
    const conversationId = crypto.randomUUID();
    await supabaseClient.from("ai_conversations").insert({
      id: conversationId,
      user_id: user.id,
      messages: [
        ...history,
        { role: "user", content: message },
        { role: "assistant", content: assistantMessage },
      ],
    });

    return new Response(
      JSON.stringify({
        id: conversationId,
        message: assistantMessage,
        usage: openAIData.usage,
      }),
      { headers: { ...corsHeaders, "Content-Type": "application/json" } }
    );
  } catch (error) {
    return new Response(JSON.stringify({ error: error.message }), {
      status: 500,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  }
});
```

#### 部署边缘函数

```bash
# 部署所有边缘函数
supabase functions deploy

# 部署指定函数
supabase functions deploy ai-chat

# 设置环境变量
supabase secrets set OPENAI_API_KEY=your-openai-api-key
```

### 5.4 配置存储桶

```bash
# 创建存储桶
supabase storage create avatars
supabase storage create documents

# 配置存储策略
# 在 Dashboard > Storage > Policies 中配置
```

---

## 6. CI/CD 自动化部署

### 6.1 GitHub Actions 配置

```yaml
# .github/workflows/deploy.yml

name: Deploy

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

env:
  SUPABASE_URL: ${{ secrets.SUPABASE_URL }}
  SUPABASE_SERVICE_KEY: ${{ secrets.SUPABASE_SERVICE_KEY }}
  OPENAI_API_KEY: ${{ secrets.OPENAI_API_KEY }}

jobs:
  # Web 部署到 Firebase
  deploy-web:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.19.0'
          channel: 'stable'
      
      - run: flutter pub get
      - run: flutter build web --release
      
      - uses: FirebaseExtended/action-hosting-deploy@v0
        with:
          repoToken: ${{ secrets.GITHUB_TOKEN }}
          firebaseServiceAccount: ${{ secrets.FIREBASE_SERVICE_ACCOUNT }}
          projectId: bizpilot-ai
          channelId: live
        env:
          FIREBASE_TOKEN: ${{ secrets.FIREBASE_TOKEN }}

  # Android 打包
  build-android:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.19.0'
          channel: 'stable'
      
      - run: flutter pub get
      - run: flutter build appbundle --release
      
      - uses: actions/upload-artifact@v4
        with:
          name: android-appbundle
          path: build/app/outputs/bundle/release/app-release.aab

  # iOS 打包 (需要 Mac)
  build-ios:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v4
      
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.19.0'
          channel: 'stable'
      
      - run: flutter pub get
      - run: flutter build ios --release
      
      - uses: actions/upload-artifact@v4
        with:
          name: ios-ipa
          path: build/ios/ipa/*.ipa
```

### 6.2 配置 GitHub Secrets

在 GitHub 仓库 Settings > Secrets 中配置:

| Secret 名称 | 描述 |
|------------|------|
| FIREBASE_SERVICE_ACCOUNT | Firebase 服务账号 JSON |
| FIREBASE_TOKEN | Firebase 访问令牌 |
| SUPABASE_URL | Supabase 项目 URL |
| SUPABASE_SERVICE_KEY | Supabase 服务密钥 |
| OPENAI_API_KEY | OpenAI API 密钥 |
| ANDROID_KEYSTORE | Base64 编码的密钥库文件 |
| ANDROID_KEYSTORE_PASSWORD | 密钥库密码 |
| ANDROID_KEY_ALIAS | 密钥别名 |
| ANDROID_KEY_PASSWORD | 密钥密码 |
| APPLE_DEVELOPER_CREDENTIALS | Apple 开发者证书 |

---

## 7. 部署检查清单

### 7.1 发布前检查

- [ ] 所有代码已提交并推送到仓库
- [ ] 所有测试通过
- [ ] 代码分析无警告 (flutter analyze)
- [ ] API 密钥已正确配置
- [ ] 环境变量已设置

### 7.2 Web 部署检查

- [ ] Firebase 项目已创建
- [ ] Hosting 已启用
- [ ] 自定义域名已配置 (可选)
- [ ] SSL 证书已生效
- [ ] 性能测试通过

### 7.3 Android 部署检查

- [ ] 密钥库已安全存储
- [ ] ProGuard/R8 配置正确
- [ ] AAB 文件大小 < 150MB
- [ ] Google Play Console 开发者账号已注册
- [ ] 应用图标和截图已准备

### 7.4 iOS 部署检查

- [ ] Apple Developer Program 已加入
- [ ] App ID 已注册
- [ ] 分发证书已创建
- [ ] 描述文件已配置
- [ ] App Store Connect 应用已创建

---

## 8. 监控与维护

### 8.1 性能监控

```yaml
# 使用 Firebase Performance Monitoring
dependencies:
  firebase_performance: ^0.9.0
```

### 8.2 崩溃报告

```yaml
# 使用 Firebase Crashlytics
dependencies:
  firebase_crashlytics: ^3.0.0
```

### 8.3 日志收集

```yaml
# 使用 Sentry
dependencies:
  sentry_flutter: ^7.0.0
```

---

## 9. 回滚方案

### 9.1 Firebase Hosting 回滚

```bash
# 查看部署历史
firebase hosting:channel:list

# 回滚到指定版本
firebase hosting:rollback --channel live

# 回滚到指定版本
firebase hosting:deploy --channel live --version <version-id>
```

### 9.2 应用回滚

| 平台 | 回滚方式 |
|------|----------|
| Firebase Hosting | 使用 Firebase Console 或 CLI 回滚 |
| Google Play | 在 Play Console 选择上一个版本 |
| App Store | 在 App Store Connect 选择上一个版本 |

---

**文档版本**: v1.0  
**更新日期**: 2026-04-07  
**维护团队**: BizPilot AI 开发团队
