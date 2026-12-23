import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

typedef Json = Map<String, dynamic>;

extension Fields on Json {
  String text(String field) => this[field]?.toString() ?? '';
  int number(String field) => int.tryParse(text(field)) ?? 0;
  bool get group => this['chatType'] == 'group';
}

class RequestError implements Exception {
  const RequestError(this.message);
  final String message;
  @override
  String toString() => message;
}

String describeError(Object error) =>
    error is RequestError ? error.message : '连接失败，请检查网络和服务地址';

class Api {
  static const base = String.fromEnvironment('API_BASE',
      defaultValue: 'http://10.0.2.2:7000/api');
  static const socket =
      String.fromEnvironment('WS_URL', defaultValue: 'ws://10.0.2.2:9688/ws');

  static void checkConfig() {
    final api = Uri.tryParse(base);
    final ws = Uri.tryParse(socket);
    if (api == null ||
        ws == null ||
        api.host.isEmpty ||
        ws.host.isEmpty ||
        !(api.scheme == 'https' || kDebugMode && api.scheme == 'http') ||
        !(ws.scheme == 'wss' || kDebugMode && ws.scheme == 'ws')) {
      throw const RequestError('请配置有效的 API_BASE 和 WS_URL，正式版仅允许 HTTPS 和 WSS');
    }
  }

  // 文件代理可能返回后端自己的 localhost 地址，移动端要从 API 网关访问。
  static String? image(String value) {
    final uri = Uri.tryParse(value);
    if (uri == null || value.isEmpty) return null;
    if (uri.path.startsWith('/api/file/object/')) {
      return '$base/${uri.path.substring(5)}';
    }
    if (uri.scheme == 'https' || kDebugMode && uri.scheme == 'http') {
      return value;
    }
    return null;
  }

  final _client = http.Client();
  String _token = '';
  VoidCallback? onExpired;

  Future<dynamic> post(String path, [Json body = const {}]) async {
    final response = await _client
        .post(Uri.parse('$base$path'),
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
              if (_token.isNotEmpty) 'Authorization': _token,
            },
            body: jsonEncode(body))
        .timeout(const Duration(seconds: 15));
    if (response.statusCode == 401) {
      onExpired?.call();
      throw const RequestError('请重新登录');
    }
    if (response.statusCode != 200) {
      throw RequestError('请求失败（HTTP ${response.statusCode}）');
    }
    if (response.bodyBytes.isEmpty) return null;
    final result = jsonDecode(utf8.decode(response.bodyBytes));
    if (result is! Json || !result.containsKey('code')) return result;
    if (result['code'] == 401) onExpired?.call();
    if (result['code'] != 0) throw RequestError(result['msg'] ?? '操作失败');
    return result['data'];
  }

  Future<Json> login(String account, String password) async {
    checkConfig();
    final user = await post('/login', {
      'userNum': account,
      'password': password,
      'clientType': 'APP',
    }) as Json;
    if (user.text('token').isEmpty || user.text('userId').isEmpty) {
      throw const RequestError('登录响应缺少身份信息');
    }
    _token = user.remove('token');
    user.remove('password');
    return user;
  }

  String get token => _token;

  Future<void> logout() async {
    await post('/logout', {'token': _token});
  }

  Future<List<Json>> list(String path) async =>
      (await post(path) as List).cast<Json>();

  void close() {
    onExpired = null;
    _token = '';
    _client.close();
  }
}
