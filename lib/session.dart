import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';

import 'api.dart';
import 'proto/ChatMessage.pb.dart';
import 'realtime.dart';

class Session extends ChangeNotifier with WidgetsBindingObserver {
  Session(this.api, this.me, this.notice) {
    im = Realtime(api, me, _connection, _frame);
    WidgetsBinding.instance.addObserver(this);
    im.connect();
    refresh();
  }

  final Api api;
  final Json me;
  final void Function(String) notice;
  late final Realtime im;
  final _updates = StreamController<String>.broadcast();
  Stream<String> get updates => _updates.stream;
  String get userId => me.text('userId');
  final drafts = <String, String>{};
  final recalled = <String>{};
  final removedChats = <String>{};
  int _membershipRevision = 0;
  final _outbox = <String, Json>{};
  final _checks = <String, Timer>{};
  bool get closed => _closed;
  Json chatInfo(Json initial) =>
      chats.firstWhere((c) => c['chatId'] == initial['chatId'],
          orElse: () => initial);
  List<Json> pendingFor(String chatId) => _outbox.values
      .where((m) => m['chatId'] == chatId)
      .toList()
      .reversed
      .toList();
  List<Json> chats = [], contacts = [], requests = [];
  int get unread => chats.fold(0, (sum, chat) => sum + chat.badgeCount);
  bool get unreadDot => chats.any((c) => c.number('unreadCount') > 0);
  int get pending => requests
      .where((r) => r['receiverId'] == userId && r['status'] == 'PENDING')
      .length;
  bool loading = true;
  String? error;
  bool _closed = false, _background = false, _again = false, _all = false;
  Timer? _debounce;
  Future<void>? _running;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      _background = true;
      im.stop();
      notifyListeners();
    } else if (state == AppLifecycleState.resumed && _background) {
      _background = false;
      im.connect();
      refresh();
      _updates.add('');
    }
  }

  void _connection(bool connected) {
    if (connected) {
      _updates.add('');
      scheduleRefresh(all: true);
    }
    notifyListeners();
  }

  void _frame(MsgBody frame) {
    final id = frame.isGroup
        ? frame.groupChatInfo.chatId
        : frame.singleChatInfo.chatId;
    if (frame.messageType == MessageType.PRESENCE ||
        frame.messageType == MessageType.FRIEND_REQUEST) {
      scheduleRefresh(all: true);
    } else if (frame.messageType == MessageType.SYSTEM && id.isEmpty) {
      if (frame.messageId.startsWith('realtime:v1:')) {
        if (frame.sender.userId != 'system' ||
            frame.singleChatInfo.user2Id != userId ||
            frame.isGroup) return;
        dynamic event;
        try {
          event = jsonDecode(frame.textContent.text);
        } on FormatException {
          return;
        }
        if (event is! Json || event['payload'] is! Json) return;
        final payload = event['payload'] as Json;
        final chatId = payload.text('chatId');
        if (event['type'] == 'group' && chatId.isNotEmpty) {
          _membershipRevision++;
          if (payload['removed'] == true) {
            _removeChat(chatId);
            chats = chats.where((c) => c['chatId'] != chatId).toList();
            notifyListeners();
          } else {
            removedChats.remove(chatId);
          }
        }
        scheduleRefresh(all: true);
        _updates.add(chatId);
      } else if (frame.textContent.text.isNotEmpty) {
        notice(frame.textContent.text);
      }
    } else if (id.isNotEmpty) {
      if (frame.messageType == MessageType.RECALL) {
        recalled.add(frame.recallContent.recallMessageId);
      }
      _updates.add(id);
      scheduleRefresh();
    }
  }

  void _removeChat(String chatId) {
    removedChats.add(chatId);
    drafts.remove(chatId);
    for (final m in pendingFor(chatId)) {
      _checks.remove(m['clientMessageId'])?.cancel();
      _outbox.remove(m['clientMessageId']);
    }
  }

  void _replaceChats(List<Json> rows) {
    if (_closed) return;
    // 离线期间被移出群时，不再继续显示内存中的旧会话。
    final visible = {for (final c in rows) c.text('chatId')};
    for (final old in chats) {
      final id = old.text('chatId');
      if (old.group && !visible.contains(id)) _removeChat(id);
    }
    removedChats.removeAll(visible);
    chats = rows;
  }

  // 离开聊天页不丢弃待确认消息；服务端快照通过 clientMessageId 替换本地气泡。
  void send(Json chat, String text,
      {Json? quote, Json? upload, String? forward}) {
    if (_closed) throw const RequestError('请重新登录');
    if (removedChats.contains(chat['chatId']))
      throw const RequestError('已不在此群聊中');
    if (chatInfo(chat).silenced) throw const RequestError('正在禁言，暂无法发送消息');
    final id = im.send(chat, text,
        reply: quote?['messageId'], forward: forward, upload: upload);
    final chatId = chat.text('chatId');
    _outbox[id] = {
      'chatId': chatId,
      'clientMessageId': id,
      'senderId': userId,
      'senderName': me['username'],
      'senderAvatarUrl': me['avatarUrl'],
      'serverTime': DateTime.now().toUtc().toIso8601String(),
      'messageType':
          upload == null ? 'TEXT' : upload.text('bizType').toUpperCase(),
      'messageText': text,
      'replySummary': quote,
      'forwardMessageId': forward,
      'localStatus': '发送中',
      if (upload != null)
        'content': {
          '${upload['bizType']}Url': upload['url'],
          'fileName': upload['originalName'],
          'fileSize': upload['size'],
        },
    };
    _checks[id] = Timer(const Duration(seconds: 8), () => checkMessage(id));
    notifyListeners();
  }

  void reconcile(Iterable<Json> rows) {
    for (final row in rows) {
      if (row['recalled'] == true) recalled.add(row.text('messageId'));
      final id = row.text('clientMessageId');
      if (row['senderId'] == userId &&
          _outbox[id]?['chatId'] == row['chatId']) {
        _outbox.remove(id);
        _checks.remove(id)?.cancel();
      }
    }
  }

  Future<void> checkMessage(String id) async {
    final row = _outbox[id];
    if (_closed || row == null || row['localStatus'] == '核对中') return;
    _checks.remove(id)?.cancel();
    row['localStatus'] = '核对中';
    notifyListeners();
    try {
      final statuses = await api.post('/chat/message/status', {
        'chatId': row['chatId'],
        'clientMessageIds': [id],
      }) as List;
      if (_closed || !_outbox.containsKey(id)) return;
      final result = statuses.single as Json;
      if (result['clientMessageId'] == id &&
          ['SENT', 'RECALLED'].contains(result['status'])) {
        _outbox.remove(id);
        _updates.add(row.text('chatId'));
        scheduleRefresh();
      }
    } catch (_) {
      // 无法核对不能判定发送失败，也不自动重发。
    } finally {
      if (!_closed) {
        row['localStatus'] = '未确认';
        notifyListeners();
      }
    }
  }

  Future<void> updateAvatar(String fileId) async {
    final data =
        await api.post('/user/update-avatar', {'fileId': fileId}) as Json;
    if (_closed) return;
    me['avatarUrl'] = data['avatarUrl'];
    notifyListeners();
  }

  Future<void> setPreference(Json chat, String key) async {
    final saved = await api.post(key == 'muted' ? '/chat/mute' : '/chat/pin', {
      'chatId': chat['chatId'],
      key: chatInfo(chat)[key] != true,
    });
    if (_closed) return;
    chatInfo(chat)[key] = saved;
    notifyListeners();
    scheduleRefresh();
  }

  // 合并短时间内的多个通知，但不丢弃请求进行中收到的最后一次变更。
  void scheduleRefresh({bool all = false}) {
    if (_closed || _background) return;
    _all |= all;
    _debounce ??= Timer(const Duration(milliseconds: 350), () {
      _debounce = null;
      refresh(all: false);
    });
  }

  Future<void> refresh({bool all = true}) {
    if (_closed) return Future.value();
    _all |= all || error != null;
    _again = true;
    return _running ??= _reload().whenComplete(() => _running = null);
  }

  Future<void> _reload() async {
    while (_again && !_closed) {
      final full = _all;
      _again = _all = false;
      try {
        final revision = _membershipRevision;
        await Future.wait<void>([
          api.list('/chat/list').then((rows) {
            if (revision == _membershipRevision) _replaceChats(rows);
          }),
          if (full)
            api.list('/contact/list').then((rows) {
              if (!_closed) contacts = rows;
            }),
          if (full)
            api.list('/contact/request/list').then((rows) {
              if (!_closed) requests = rows;
            }),
        ]);
        error = null;
      } catch (e) {
        error = describeError(e);
      }
      loading = false;
      if (!_closed) notifyListeners();
    }
  }

  @override
  void dispose() {
    _closed = true;
    WidgetsBinding.instance.removeObserver(this);
    _debounce?.cancel();
    for (final timer in _checks.values) {
      timer.cancel();
    }
    _outbox.clear();
    drafts.clear();
    im.stop();
    _updates.close();
    api.close();
    super.dispose();
  }
}
