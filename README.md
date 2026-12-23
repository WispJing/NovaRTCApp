# NovaRTCApp

NovaRTC 的独立 Flutter 移动客户端，首版面向 Android，应用标识 `io.github.xiaotang.novartc.app`。使用 Flutter 原生渲染，不依赖 WebView。开发分支为 `develop`。

## 当前范围

- 注册、登录与退出，使用 `APP` 登录类型。令牌只保存在内存中。
- 消息、联系人、我的三个标签页，提供会话摘要、未读数、好友申请计数、搜索与下拉刷新。
- WebSocket 二进制 Protobuf 认证、心跳、断线重连和回前台刷新。已提供文本组帧接口，首版不含聊天详情、发送界面、好友申请处理或离线推送。

## 开发运行

使用 Flutter 3.27.0 / Dart 3.6、Android SDK 和 JDK 17。启动 NovaRTC 后端后，在工程根目录执行：

```sh
flutter pub get
flutter run
```

Android 官方模拟器默认通过 `10.0.2.2` 访问开发机的 REST `7000/api` 和 WebSocket `9688/ws`。真机调试需同时指定两条可达地址，例：

```sh
flutter run --dart-define=API_BASE=http://192.168.1.10:7000/api --dart-define=WS_URL=ws://192.168.1.10:9688/ws
```

`API_BASE` 不带末尾斜杠。明文连接仅限可信开发网络中的 Debug 模式。正式发布前须配置 HTTPS、WSS 和正式签名，不能使用模板的调试签名。

## 协议维护

`lib/proto/` 已包含生成的 Dart 代码，独立检出不需要后端源码。更新协议时，将 NovaRTC 后端仓库与本仓库并列放置，确保 `dart` 和 `protoc` 在 PATH 中，在 Windows PowerShell 执行 `./tool/generate.ps1`，不要手改生成文件。

## 手工检查

1. 用测试账号登录，核对会话列表、未读数和联系人；搜索后切换标签，确认搜索条件重置。
2. 从其他账号发送消息，检查摘要及未读数。切到后台再返回，确认连接恢复并补刷列表。
3. 退出后更换账号，确认旧账号的数据不再显示。

## 许可证

本项目按 [GNU Affero General Public License v3.0](LICENSE)（`AGPL-3.0-only`）授权。源码：https://github.com/WispJing/NovaRTCApp
