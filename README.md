# WeChat Clone

一个使用Flutter构建的类似微信的移动端应用。

## 功能特性

### 已实现功能
- ✅ 聊天列表页面
- ✅ 聊天详情页面
- ✅ 联系人列表页面
- ✅ 联系人详情页面
- ✅ 发现页面
- ✅ 个人资料页面
- ✅ 底部导航栏
- ✅ 消息未读数显示
- ✅ 实时聊天功能
- ✅ 联系人搜索功能
- ✅ 响应式UI设计

### 待实现功能
- 🔲 语音消息
- 🔲 图片消息
- 🔲 视频消息
- 🔲 文件传输
- 🔲 朋友圈功能
- 🔲 扫一扫功能
- 🔲 支付功能
- 🔲 群聊功能
- 🔲 音视频通话
- 🔲 小程序

## 技术栈

- **Flutter**: 跨平台移动应用开发框架
- **Provider**: 状态管理
- **Cached Network Image**: 网络图片缓存
- **Intl**: 国际化和日期格式化
- **Badges**: 徽章显示
- **Shared Preferences**: 本地数据存储

## 项目结构

```
lib/
├── main.dart                 # 应用入口
├── models/                   # 数据模型
│   ├── chat_message.dart
│   ├── chat_conversation.dart
│   ├── contact.dart
│   └── user.dart
├── providers/                # 状态管理
│   ├── chat_provider.dart
│   ├── contact_provider.dart
│   └── user_provider.dart
└── screens/                  # 页面
    ├── home_screen.dart
    ├── chat_list_screen.dart
    ├── chat_detail_screen.dart
    ├── contact_list_screen.dart
    ├── contact_detail_screen.dart
    ├── discover_screen.dart
    └── profile_screen.dart
```

## 安装和运行

### 前提条件
- Flutter SDK (>=3.0.0)
- Dart SDK
- Android Studio 或 VS Code
- Android 模拟器或真机

### 安装步骤

1. 克隆项目
```bash
git clone <repository-url>
cd wechat_clone
```

2. 安装依赖
```bash
flutter pub get
```

3. 运行应用
```bash
flutter run
```

## 设计说明

### 颜色主题
- 主色调: `#07C160` (微信绿)
- 背景色: `#EDEDED`
- AppBar背景: `#393A3F`
- 底部导航栏背景: `#F7F7F7`

### UI特点
- 遵循微信的设计语言
- 使用Material Design组件
- 支持深色模式适配
- 响应式布局设计

## 贡献指南

1. Fork 项目
2. 创建功能分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 打开 Pull Request

## 许可证

本项目仅用于学习和演示目的。

## 联系方式

如有问题或建议，请通过以下方式联系：
- 邮箱: your-email@example.com
- GitHub Issues: [项目Issues页面]

---

**注意**: 这是一个学习项目，不用于商业用途。所有设计和功能仅供参考学习。