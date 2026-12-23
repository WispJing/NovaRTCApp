import 'dart:async';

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
  List<Json> chats = [], contacts = [], requests = [];
  int get unread =>
      chats.fold(0, (sum, chat) => sum + chat.number('unreadCount'));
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
            frame.singleChatInfo.user2Id != userId) return;
        scheduleRefresh(all: true);
        _updates.add('');
      } else if (frame.textContent.text.isNotEmpty) {
        notice(frame.textContent.text);
      }
    } else if (id.isNotEmpty) {
      _updates.add(id);
      scheduleRefresh();
    }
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
        await Future.wait([
          api.list('/chat/list').then((rows) => chats = rows),
          if (full) api.list('/contact/list').then((rows) => contacts = rows),
          if (full)
            api.list('/contact/request/list').then((rows) => requests = rows),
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
    im.stop();
    _updates.close();
    api.close();
    super.dispose();
  }
}
