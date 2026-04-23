# AI聚合平台APP - 完整打包编译指南

## 📁 项目结构

```
ai_sharp_app/
├── lib/
│   ├── main.dart                          # APP入口
│   └── app/
│       ├── core/
│       │   ├── theme/
│       │   │   └── app_theme.dart         # 深色极简主题配置
│       │   ├── services/
│       │   │   ├── api_service.dart       # API服务（需修改后端地址）
│       │   │   └── storage_service.dart    # 本地存储服务
│       │   └── models/
│       │       └── ai_tool.dart           # AI工具模型
│       ├── routes/
│       │   └── app_pages.dart             # 路由配置
│       └── views/
│           ├── main/
│           │   └── main_view.dart         # 底部导航主页
│           ├── home/
│           │   ├── home_controller.dart
│           │   └── home_view.dart         # 首页
│           ├── square/
│           │   ├── square_controller.dart
│           │   └── square_view.dart       # 功能广场
│           ├── creation/
│           │   ├── creation_controller.dart
│           │   └── creation_view.dart     # 创作中心
│           ├── mine/
│           │   ├── mine_controller.dart
│           │   └── mine_view.dart         # 我的页面
│           └── tools/
│               ├── video/                  # 图文转视频
│               ├── copywriting/           # AI文案生成
│               ├── drawing/                # AI绘画
│               ├── voiceover/              # AI配音
│               ├── image_tools/            # 图片工具箱
│               └── chat/                   # AI问答
└── android/                               # Android原生配置
```

## 🔧 后端接口配置

**文件位置**: `lib/app/core/services/api_service.dart`

```dart
// 第6行，修改为你的服务器地址
static const String baseUrl = 'http://你的服务器IP:8000/api';
```

**接口对应关系**:

| APP功能 | 后端接口 | 说明 |
|---------|----------|------|
| 图文转视频 | POST /api/generate-video | 上传图片+参数生成视频 |
| AI文案 | POST /api/generate-copywriting | 按分类生成文案 |
| 获取模板 | GET /api/templates | 获取视频模板列表 |
| 获取BGM | GET /api/bgm | 获取背景音乐列表 |
| 获取特效 | GET /api/effects | 获取转场特效列表 |
| 播放视频 | GET /api/video/{name} | 获取生成的视频文件 |

## 🛠️ 环境要求

- **Flutter SDK**: 3.13.0 或更高版本
- **Dart SDK**: 3.0.0 或更高版本
- **Android Studio**: 2023.1 或更高版本
- **Android SDK**: API 34 (Android 14)
- **目标系统**: Android 10 (API 24) ~ Android 14 (API 34)

## 📦 编译打包步骤

### 步骤1: 安装Flutter环境

1. 下载Flutter SDK: https://flutter.dev/docs/get-started/install/windows
2. 解压到 `D:\Flutter` 或 `C:\flutter`
3. 添加到系统PATH环境变量
4. 运行 `flutter doctor` 检查环境

### 步骤2: 安装依赖

```bash
cd ai_sharp_app
flutter pub get
```

### 步骤3: 修改后端地址

编辑 `lib/app/core/services/api_service.dart`:
```dart
static const String baseUrl = 'http://192.168.1.100:8000/api';  // 改为你的服务器IP
```

### 步骤4: 运行调试版本

```bash
flutter run
```

### 步骤5: 构建Release版本

```bash
# 构建Debug APK
flutter build apk --debug

# 构建Release APK（推荐）
flutter build apk --release

# 构建Bundle（Google Play分发）
flutter build appbundle --release
```

### 步骤6: 生成签名文件（可选）

```bash
# 生成签名密钥
keytool -genkey -v -keystore my-release-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias my-key-alias
```

编辑 `android/app/build.gradle` 添加签名配置:
```gradle
signingConfigs {
    release {
        storeFile file('my-release-key.jks')
        storePassword '密码'
        keyAlias 'my-key-alias'
        keyPassword '密码'
    }
}
buildTypes {
    release {
        signingConfig signingConfigs.release
    }
}
```

### 步骤7: APK位置

编译完成后，APK文件位于:
- Debug: `build/app/outputs/flutter-apk/app-debug.apk`
- Release: `build/app/outputs/flutter-apk/app-release.apk`

## 📱 APP功能清单

### 首页
- ✅ 热门AI功能入口（6大核心功能）
- ✅ 每日推荐卡片
- ✅ 最近使用工具
- ✅ 快捷创作入口

### 功能广场
- ✅ 全部分类筛选
- ✅ 12个AI工具展示
- ✅ 分类图标+描述

### 创作中心
- ✅ 全部/视频/图片/文案分类
- ✅ 作品预览卡片
- ✅ 快捷创作FAB按钮

### AI核心功能
- ✅ 图文转视频（模板+BGM+字幕）
- ✅ AI文案生成（5种类型）
- ✅ AI绘画（文生图/图生图/写真）
- ✅ AI配音（多音色+变速）
- ✅ 图片工具箱（抠图/修复/放大/证件照）
- ✅ AI问答聊天
- ✅ AI字幕（预留）
- ✅ 去水印（预留）

### 我的页面
- ✅ 用户信息卡片
- ✅ 统计数据展示
- ✅ 设置/清理缓存/隐私协议等功能

## 🎨 UI特性

- **深色极简风格**: #0D0D0D 深色背景
- **渐变配色**: #6366F1 → #EC4899 紫粉渐变
- **毛玻璃效果**: BackdropFilter实现
- **圆角卡片**: 16px圆角统一风格
- **流畅动画**: flutter_animate过渡效果
- **全面屏适配**: SafeArea + 动态调整

## ⚠️ 注意事项

1. **后端服务**: 确保FastAPI后端正常运行并可访问
2. **网络权限**: AndroidManifest已配置网络权限
3. **存储权限**: 需要READ/WRITE_EXTERNAL_STORAGE权限
4. **相机权限**: 图片上传功能需要CAMERA权限
5. **HTTP明文**: android:usesCleartextTraffic="true" 已配置

## 🔄 扩展新AI功能

1. 在 `lib/app/core/models/ai_tool.dart` 添加新工具模型
2. 在对应Controller中实现业务逻辑
3. 在 `lib/app/routes/app_pages.dart` 添加路由
4. 创建新的View和Controller文件

## 📞 技术支持

- Flutter文档: https://flutter.dev/docs
- GetX状态管理: https://github.com/jonataslaw/getx
- Dio网络请求: https://github.com/flutterchina/dio
