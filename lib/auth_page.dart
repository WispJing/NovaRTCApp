import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'api.dart';
import 'widgets.dart';

class AuthPage extends StatefulWidget {
  const AuthPage(this.onLogin, this.reason, {super.key});
  final void Function(Api, Json) onLogin;
  final String? reason;
  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final account = TextEditingController(),
      password = TextEditingController(),
      confirm = TextEditingController(),
      nickname = TextEditingController(),
      email = TextEditingController();
  late String? error = widget.reason;
  bool register = false, busy = false, obscure = true;
  bool remember = false;
  final preferences = SharedPreferencesAsync();

  @override
  void initState() {
    super.initState();
    restoreAccount();
  }

  Future<void> restoreAccount() async {
    try {
      final saved = await preferences.getString('loginAccount');
      if (!mounted ||
          busy ||
          register ||
          saved == null ||
          account.text.isNotEmpty) return;
      setState(() {
        account.text = saved;
        remember = true;
      });
    } catch (_) {
      // 本地偏好不可用时仍允许登录。
    }
  }

  @override
  void dispose() {
    for (final input in [account, password, confirm, nickname, email]) {
      input.dispose();
    }
    super.dispose();
  }

  void toggle() => setState(() {
        register = !register;
        password.clear();
        confirm.clear();
        obscure = true;
        error = null;
      });

  Future<void> submit() async {
    if (busy) return;
    final id = account.text.trim();
    final pass = password.text;
    final name = nickname.text.trim();
    final mail = email.text.trim();
    final api = Api();
    var signedIn = false;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      if (id.isEmpty || pass.isEmpty) throw const RequestError('请填写用户编号和密码');
      if (register) {
        if (!RegExp(r'^[A-Za-z0-9_]{3,20}$').hasMatch(id)) {
          throw const RequestError('编号应为 3～20 位字母、数字或下划线');
        }
        if (name.isEmpty || name.length > 20)
          throw const RequestError('昵称应为 1～20 个字符');
        if (mail.isNotEmpty &&
            !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(mail)) {
          throw const RequestError('邮箱格式不正确');
        }
        if (pass.length < 6) throw const RequestError('密码至少 6 位');
        if (pass != confirm.text) throw const RequestError('两次密码不一致');
        Api.checkConfig();
        await api.post('/register',
            {'userNum': id, 'username': name, 'password': pass, 'email': mail});
        if (!mounted) return;
        toggle();
        toast(context, '注册成功，请登录');
      } else {
        final me = await api.login(id, pass);
        if (!mounted) return;
        try {
          if (remember) {
            await preferences.setString('loginAccount', id);
          } else {
            await preferences.remove('loginAccount');
          }
        } catch (_) {
          // 密码和令牌不写入本地偏好。
        }
        if (!mounted) return;
        signedIn = true;
        widget.onLogin(api, me);
      }
    } catch (e) {
      if (mounted) setState(() => error = describeError(e));
    } finally {
      if (!signedIn) api.close();
      if (mounted) setState(() => busy = false);
    }
  }

  Widget field(TextEditingController input, String label, IconData icon,
          {bool secret = false, bool last = false}) =>
      Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: TextField(
            controller: input,
            enabled: !busy,
            obscureText: secret && obscure,
            autocorrect: !secret,
            enableSuggestions: !secret,
            keyboardType: input == email
                ? TextInputType.emailAddress
                : TextInputType.text,
            textInputAction: last ? TextInputAction.done : TextInputAction.next,
            onSubmitted: last ? (_) => submit() : null,
            decoration: InputDecoration(
                labelText: label,
                prefixIcon: Icon(icon),
                suffixIcon: input != password
                    ? null
                    : IconButton(
                        tooltip: obscure ? '显示密码' : '隐藏密码',
                        onPressed: () => setState(() => obscure = !obscure),
                        icon: Icon(obscure
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined))),
          ));

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xffa8ded2),
        body: CustomPaint(
            painter: _Dots(),
            child: SafeArea(
                child: Center(
              child: SingleChildScrollView(
                  padding: const EdgeInsets.all(22),
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 400),
                    padding: EdgeInsets.all(
                        MediaQuery.sizeOf(context).width < 430 ? 20 : 32),
                    decoration: BoxDecoration(
                        color: paper,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: strong, width: 3),
                        boxShadow: const [
                          BoxShadow(
                              color: Color(0x1f3d3428), offset: Offset(0, 10))
                        ]),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text('🏝️',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 44)),
                          const SizedBox(height: 8),
                          Text(register ? '注册新账号' : 'NovaRTC IM',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w900,
                                  color: ink,
                                  fontSize: 24)),
                          const SizedBox(height: 6),
                          Text(
                              register
                                  ? '选择你的编号，搬进 NovaRTC 小岛'
                                  : '登录你的小岛，和好友聊天吧',
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: muted)),
                          const SizedBox(height: 26),
                          field(account, register ? '用户编号' : '账号',
                              Icons.alternate_email_rounded),
                          if (register) ...[
                            field(nickname, '昵称', Icons.face_rounded),
                            field(email, '邮箱（选填）', Icons.mail_outline_rounded),
                          ],
                          field(password, '密码', Icons.lock_outline,
                              secret: true, last: !register),
                          if (register)
                            field(confirm, '确认密码', Icons.lock_outline,
                                secret: true, last: true),
                          if (!register)
                            CheckboxListTile(
                                value: remember,
                                title: const Text('记住账号',
                                    style: TextStyle(fontSize: 14)),
                                contentPadding: EdgeInsets.zero,
                                dense: true,
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                                onChanged: busy
                                    ? null
                                    : (v) =>
                                        setState(() => remember = v == true)),
                          if (error != null)
                            Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Text(error!,
                                    style: TextStyle(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .error))),
                          FilledButton(
                              onPressed: busy ? null : submit,
                              child: Text(busy
                                  ? '请稍候…'
                                  : register
                                      ? '注册'
                                      : '登录')),
                          TextButton(
                              onPressed: busy ? null : toggle,
                              child: Text(register ? '已有账号，返回登录' : '注册新账号 →')),
                        ]),
                  )),
            ))),
      );
}

class _Dots extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0x55ffffff);
    for (double y = 21; y < size.height; y += 42) {
      for (double x = 21; x < size.width; x += 42) {
        canvas.drawCircle(Offset(x, y), 6, paint);
      }
    }
    canvas.drawRect(Rect.fromLTWH(0, size.height - 90, size.width, 90),
        paint..color = const Color(0xff8ac68a));
    canvas.drawRect(Rect.fromLTWH(0, size.height - 90, size.width, 4),
        paint..color = const Color(0xff6fae6f));
  }

  @override
  bool shouldRepaint(_Dots oldDelegate) => false;
}
