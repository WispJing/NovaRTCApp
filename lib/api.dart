import 'dart:async';
import 'dart:convert';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';

typedef Json = Map<String, dynamic>;

extension Fields on Json {
  String text(String field) => this[field]?.toString() ?? '';
  int number(String field) => int.tryParse(text(field)) ?? 0;
  bool get group => this['chatType'] == 'group';
  bool get silenced =>
      group &&
      ((this['muteAll'] == true && this['role'] == 'MEMBER') ||
          (DateTime.tryParse(text('muteUntil'))?.isAfter(DateTime.now()) ??
              false));
  int get badgeCount => group && this['muted'] == true
      ? (this['unreadMentionMessageIds'] as List?)?.length ?? 0
      : number('unreadCount');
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
  static const _api = String.fromEnvironment('API_BASE');
  static const _ws = String.fromEnvironment('WS_URL');
  static late final String base;
  static late final String socket;

  static Future<void> loadConfig() async {
    final config = _api.isNotEmpty && _ws.isNotEmpty
        ? <String, dynamic>{}
        : jsonDecode(await rootBundle.loadString('assets/config.json')) as Json;
    base = (_api.isEmpty ? config.text('API_BASE') : _api).trim();
    socket = (_ws.isEmpty ? config.text('WS_URL') : _ws).trim();
    checkConfig();
  }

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
    final proxy = attachment(value);
    if (proxy != null) return proxy.toString();
    if (uri.scheme == 'https' || kDebugMode && uri.scheme == 'http') {
      return value;
    }
    return null;
  }

  // 附件仅允许走本站文件代理，不把任意消息正文交给系统打开。
  static Uri? attachment(String value) {
    final uri = Uri.tryParse(value);
    if (uri == null || !uri.path.startsWith('/api/file/object/')) return null;
    return Uri.parse('$base/${uri.path.substring(5)}');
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
    return _decode(response);
  }

  Future<Json> upload(XFile file, String type) async {
    final length = await file.length();
    final limit = type == 'avatar' ? 5 : 20;
    if (length <= 0 || length > limit * 1024 * 1024) {
      throw RequestError('请选择非空且不超过 $limit MB 的文件');
    }
    final request =
        http.MultipartRequest('POST', Uri.parse('$base/file/upload'))
          ..followRedirects = false
          ..headers['Authorization'] = _token
          ..fields['bizType'] = type
          ..files.add(http.MultipartFile('file', file.openRead(), length,
              contentType: MediaType.parse(
                  lookupMimeType(file.name) ?? 'application/octet-stream'),
              filename: file.name));
    final response = await _client
        .send(request)
        .then(http.Response.fromStream)
        .timeout(const Duration(seconds: 120));
    final data = _decode(response) as Json;
    if (attachment(data.text('url')) == null)
      throw const RequestError('文件地址无效');
    return data;
  }

  dynamic _decode(http.Response response) {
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
