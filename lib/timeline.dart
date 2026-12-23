import 'dart:async';

import 'package:flutter/foundation.dart';

import 'api.dart';
import 'session.dart';

// WebSocket 通知只触发刷新，正文和会话序号以服务端的无标读快照为准。
class Timeline extends ChangeNotifier {
  Timeline(this.session, this.chat) {
    _subscription = session.updates.listen((changed) {
      if (changed.isNotEmpty && changed != id) return;
      if (!atBottom) {
        deferred = true;
        notifyListeners();
        return;
      }
      _timer ??= Timer(const Duration(milliseconds: 120), () {
        _timer = null;
        load();
      });
    });
    load();
  }

  final Session session;
  final Json chat;
  String get id => chat.text('chatId');
  late final StreamSubscription<String> _subscription;
  Timer? _timer;
  List<Json> rows = [];
  int? _cursor;
  final _delivered = <String>{};
  bool atBottom = true, deferred = false, loading = false, hasMore = false;
  bool _again = false, _closed = false, _marking = false, failedOlder = false;
  String? error, _boundary;
  bool get stopped => _closed || session.closed;

  void position(bool bottom) {
    if (bottom == atBottom) return;
    atBottom = bottom;
    if (bottom && deferred) load();
  }

  Future<void> load({bool older = false}) async {
    if (stopped || older && !hasMore) return;
    if (loading) {
      if (!older) _again = true;
      return;
    }
    loading = true;
    error = null;
    notifyListeners();
    try {
      final page = await session.api.post('/chat/history/snapshot', {
        'chatId': id,
        'limit': 40,
        if (older) 'beforeChatSeq': _cursor,
      }) as Json;
      if (stopped) return;
      if (page['chatId'] != id) throw const RequestError('会话已变更');
      final records = (page['records'] as List).cast<Json>();
      if (!older && !atBottom && rows.isNotEmpty) {
        deferred = true;
        return;
      }
      // 跨页去重；断线期间超过整页且无交集时重置游标，不能把不连续的两段拼起来。
      final fresh = {for (final row in records) row.text('messageId'): row};
      final overlaps =
          rows.isNotEmpty && fresh.containsKey(rows.first['messageId']);
      final retain = older ||
          (overlaps &&
              page['hasMore'] == true &&
              rows.length >= records.length);
      if (!retain || older) {
        _cursor = page.number('nextBeforeChatSeq');
        hasMore = page['hasMore'] == true && _cursor! > 0;
      }
      rows = <String, Json>{
        if (retain)
          for (final row in rows) row.text('messageId'): row,
        ...fresh,
      }.values.toList()
        ..sort((a, b) => b.number('chatSeq').compareTo(a.number('chatSeq')));
      if (!older) deferred = false;
      session.reconcile(records);
      if (!chat.group) _confirmDelivery(records);
    } catch (e) {
      error = describeError(e);
      failedOlder = older;
    } finally {
      loading = false;
      if (!stopped) {
        notifyListeners();
        if (_again) {
          _again = false;
          load();
        }
      }
    }
  }

  Future<void> _confirmDelivery(List<Json> records) async {
    final ids = [
      for (final m in records)
        if (m['senderId'] != session.userId &&
            m['recalled'] != true &&
            _delivered.add(m.text('messageId')))
          m.text('messageId')
    ];
    if (ids.isEmpty) return;
    try {
      final ok = await session.api
          .post('/chat/delivery', {'chatId': id, 'messageIds': ids});
      if (ok != true) _delivered.removeAll(ids);
    } catch (_) {
      _delivered.removeAll(ids);
    }
  }

  // 由页面确认当前路由、前台和滚动位置后调用，固定请求发起时已渲染的末条消息。
  Future<void> markVisible() async {
    if (stopped || _marking || !atBottom || deferred || rows.isEmpty) return;
    final boundary = rows.first.text('messageId');
    if (_boundary == boundary || boundary.isEmpty) return;
    if (session.chatInfo(chat).number('unreadCount') == 0 &&
        !rows.any((m) => m['senderId'] != session.userId && m['read'] != true))
      return;
    _marking = true;
    try {
      await session.api.post(
          '/chat/read/through', {'chatId': id, 'throughMessageId': boundary});
      if (stopped) return;
      _boundary = boundary;
      session.scheduleRefresh();
    } catch (_) {
      // 下一次前台刷新或回到底部时再试，不乐观清除未读角标。
    } finally {
      _marking = false;
      if (!stopped && rows.isNotEmpty && rows.first['messageId'] != boundary)
        notifyListeners();
    }
  }

  Future<void> recall(String messageId) async {
    await session.api
        .post('/chat/recall', {'chatId': id, 'messageId': messageId});
    if (session.closed) return;
    session.recalled.add(messageId);
    session.scheduleRefresh();
    if (!_closed) notifyListeners();
  }

  @override
  void dispose() {
    _closed = true;
    _subscription.cancel();
    _timer?.cancel();
    super.dispose();
  }
}
