import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'api.dart';
import 'auth_page.dart';
import 'home_page.dart';
import 'session.dart';
import 'widgets.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Api.loadConfig();
  } catch (error) {
    final message = error is RequestError
        ? error.message
        : '无法读取服务地址，请检查 assets/config.json 的内容和格式';
    runApp(MaterialApp(
      home: Scaffold(body: Center(child: Text(message))),
    ));
    return;
  }
  runApp(const NovaApp());
}

class NovaApp extends StatefulWidget {
  const NovaApp({super.key});
  @override
  State<NovaApp> createState() => _NovaAppState();
}

class _NovaAppState extends State<NovaApp> {
  Session? session;
  String? reason;
  var messenger = GlobalKey<ScaffoldMessengerState>();

  void login(Api api, Json me) {
    api.onExpired = () => exit(api, '登录已失效，请重新登录');
    setState(() {
      messenger = GlobalKey<ScaffoldMessengerState>();
      session = Session(api, me, (message) {
        messenger.currentState?.showSnackBar(SnackBar(content: Text(message)));
      });
    });
  }

  void exit(Api api, String? message) {
    if (session?.api != api) return;
    messenger.currentState?.clearSnackBars();
    session!.dispose();
    setState(() {
      messenger = GlobalKey<ScaffoldMessengerState>();
      session = null;
      reason = message;
    });
  }

  Future<void> logout() async {
    final api = session!.api;
    try {
      await api.logout().timeout(const Duration(seconds: 5));
      exit(api, null);
    } catch (_) {
      exit(api, '已退出本机，未能确认服务器注销');
    }
  }

  @override
  void dispose() {
    session?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final current = session;
    // 令牌失效时连同聊天页、对话框、输入内容一起销毁，禁止返回上一个账号。
    return MaterialApp(
      key: ObjectKey(current),
      title: 'NovaRTC',
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: messenger,
      locale: const Locale('zh', 'CN'),
      supportedLocales: const [Locale('zh', 'CN')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: islandTheme(),
      home:
          current == null ? AuthPage(login, reason) : HomePage(current, logout),
    );
  }
}
