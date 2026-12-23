# NovaRTCApp

NovaRTC 的独立 Flutter 移动客户端，首版面向 Android，应用标识 `io.github.xiaotang.novartc.app`。使用 Flutter 原生渲染，不依赖 WebView。开发分支为 `develop`。

## 当前范围

- 注册、登录、记住账号、更换头像与退出。使用 `APP` 登录类型，仅按用户选择保存编号，不持久化密码和令牌。
- 暖阳薄荷主题，宽度达到 760 逻辑像素时切换为侧栏、会话列表和聊天区三栏界面。手机使用底部导航、全屏聊天与长按菜单；鼠标可使用右键菜单。
- 搜索会话与联系人，置顶、免打扰、按消息边界标读，收发和处理好友申请，从通讯录打开单聊或建群。
- 单聊和群聊支持分页历史、文字、表情、图片和图文、视频及文件，支持复制、引用、纯文本转发、撤回、图片缩放预览。视频、语音和普通文件的打开交由外部应用处理。附件上限 20 MB，头像上限 5 MB。
- 群设置支持邀请、群公告、禁言、管理员、群主转让、移除成员、退群和解散，实际权限由服务端校验。
- WebSocket Protobuf 认证、心跳、重连，收到通知后用无标读快照同步消息。单聊展示发送、送达和已读状态。发送结果未确认时可点击核对，不自动重发。文字草稿仅本次登录有效。
- 尚未提供录音、音视频通话、离线推送和持久化消息缓存。

## 开发运行

使用 Flutter 3.27.0 / Dart 3.6、Android SDK 和 JDK 17。启动 NovaRTC 后端后，在工程根目录执行：

```sh
flutter pub get
```

使用 Android 模拟器时，先列出已创建的虚拟设备，再按 ID 启动。以下以 `NovaRTC_API_35` 为例：

```sh
flutter emulators
flutter emulators --launch NovaRTC_API_35
```

等模拟器显示 Android 桌面后，查看已连接的设备并运行 APP。将 `emulator-5554` 替换为 `flutter devices` 列出的实际设备 ID：

```sh
flutter devices
flutter run -d emulator-5554
```

### 服务地址配置

修改 [assets/config.json](assets/config.json) 中的 `API_BASE`（REST 地址，含 `/api`）和 `WS_URL`（WebSocket 地址，含 `/ws`）。确保设备能访问这两个端口。配置会打包进应用，请勿存放密钥。修改后重新运行 `flutter run`；已安装的 APK 需要重新打包并安装。

临时切换后端时可使用 `--dart-define`，同名参数优先于配置文件，例如：

```sh
flutter run --dart-define=API_BASE=http://192.168.1.10:7000/api --dart-define=WS_URL=ws://192.168.1.10:9688/ws
```

`API_BASE` 不带末尾斜杠。明文连接仅限可信开发网络中的 Debug 模式。正式发布前须配置 HTTPS、WSS 和正式签名，不能使用模板的调试签名。

本地已有 Windows 工程时，执行 `flutter run -d windows` 可调试 Windows 版。安装新插件后请先 `flutter pub get` 并完整重启应用。若 Windows 提示插件需要符号链接，请开启开发者模式。若启动时报 `_createDevFS` 临时目录拒绝访问，可在当前 PowerShell 会话临时指定可写目录，不改变系统权限：

```powershell
$env:TEMP = $env:TMP = (New-Item -ItemType Directory -Force .dart_tool/dev-temp).FullName
flutter --no-version-check run -d windows
```

## 协议维护

`lib/proto/` 已包含生成的 Dart 代码，独立检出不需要后端源码。更新协议时，将 NovaRTC 后端仓库与本仓库并列放置，确保 `dart` 和 `protoc` 在 PATH 中，在 Windows PowerShell 执行 `./tool/generate.ps1`，不要手改生成文件。

## 手工检查

1. 用测试账号登录，核对会话列表、未读数和联系人；搜索后切换标签，确认搜索条件重置。
2. 使用两位测试用户添加好友，从联系人进入聊天。发送文字、图片、文件，检查回执、引用、撤回和转发。上翻加载历史时接收新消息，确认列表不跳动，回到底部后才标读。
3. 创建临时群，分别用群主和成员账号检查公告、邀请、禁言与权限边界。核对免打扰群的数字角标仅统计提及消息。
4. 切后台再返回，确认连接恢复并补刷列表。宽屏窗口缩窄时检查导航、输入框及文字草稿。退出后更换账号，确认旧账号的数据不再显示。

## 许可证

本项目按 [GNU Affero General Public License v3.0](LICENSE)（`AGPL-3.0-only`）授权。源码：https://github.com/WispJing/NovaRTCApp
