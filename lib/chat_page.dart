import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'api.dart';
import 'chat_editor.dart';
import 'groups.dart';
import 'message_bubble.dart';
import 'session.dart';
import 'timeline.dart';
import 'widgets.dart';

class ChatPage extends StatefulWidget {
  const ChatPage(this.session, this.initial,
      {this.embedded = false, required this.onClose, super.key});
  final Session session;
  final Json initial;
  final bool embedded;
  final VoidCallback onClose;
  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> with WidgetsBindingObserver {
  Session get session => widget.session;
  Json get chat => session.chatInfo(widget.initial);
  late final messages = Timeline(session, widget.initial);
  final scroll = ScrollController();
  Json? quote;
  Timer? muteTimer;
  String? muteUntil;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    session.addListener(updateMute);
    updateMute();
    scroll.addListener(checkPosition);
  }

  void updateMute() {
    if (muteUntil == chat['muteUntil']) return;
    muteUntil = chat['muteUntil'];
    muteTimer?.cancel();
    final delay =
        DateTime.tryParse(muteUntil ?? '')?.difference(DateTime.now());
    if (delay != null && !delay.isNegative)
      muteTimer = Timer(delay, () {
        if (mounted) setState(() {});
      });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    session.removeListener(updateMute);
    muteTimer?.cancel();
    messages.dispose();
    scroll.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) checkPosition();
  }

  void checkPosition() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !scroll.hasClients || messages.stopped) return;
      final atBottom = scroll.offset <= 8;
      messages.position(atBottom);
      if (atBottom &&
          WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed &&
          ModalRoute.of(context)?.isCurrent == true) messages.markVisible();
    });
  }

  void latest() {
    if (scroll.hasClients) scroll.jumpTo(0);
    messages.position(true);
    checkPosition();
  }

  Future<void> forward(Json row) async {
    final choices = session.chats;
    final target = await showModalBottomSheet<Json>(
        context: context,
        showDragHandle: true,
        builder: (context) => SafeArea(
                child: Column(children: [
              const Text('转发到会话',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
              Expanded(
                  child: ListView.builder(
                      itemCount: choices.length,
                      itemBuilder: (_, i) {
                        final c = choices[i];
                        return ListTile(
                            leading: Avatar(
                                c.text('title'), c.text('avatarUrl'),
                                size: 36),
                            title: Text(c.text('title')),
                            enabled: !c.silenced,
                            onTap: () => Navigator.pop(context, c));
                      })),
            ])));
    if (!mounted || target == null) return;
    final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
                title: Text('转发给 ${target.text('title')}？'),
                content: Text(row.text('messageText'),
                    maxLines: 4, overflow: TextOverflow.ellipsis),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('取消')),
                  FilledButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text('转发'))
                ]));
    if (!mounted || confirmed != true) return;
    session.send(target, row.text('messageText'),
        forward: row.text('messageId'));
    if (target['chatId'] == messages.id) latest();
    toast(context, '正在转发给 ${target.text('title')}');
  }

  Future<void> menu(Json row, Offset? point) async {
    final sent = row.text('messageId').isNotEmpty;
    final time = DateTime.tryParse(row.text('serverTime'));
    final canRecall = sent &&
        row['senderId'] == session.userId &&
        time != null &&
        DateTime.now().difference(time) < const Duration(minutes: 2);
    final actions = <String, MenuChoice>{
      if (row.text('messageText').isNotEmpty)
        'copy': (Icons.copy_rounded, '复制'),
      if (sent) 'quote': (Icons.format_quote, '引用'),
      if (sent && row['messageType'] == 'TEXT')
        'forward': (Icons.forward, '转发'),
      if (canRecall) 'recall': (Icons.undo_rounded, '撤回'),
    };
    if (actions.isEmpty) return;
    final action = await actionsFor(context, actions, anchor: point);
    if (!mounted || session.recalled.contains(row['messageId'])) return;
    try {
      switch (action) {
        case 'copy':
          await Clipboard.setData(ClipboardData(text: row.text('messageText')));
          if (mounted) toast(context, '已复制');
        case 'quote':
          setState(() => quote = row);
        case 'forward':
          await forward(row);
        case 'recall':
          final ok = await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                      title: const Text('撤回消息'),
                      content: const Text('撤回后不可恢复，关联文件也会被删除。'),
                      actions: [
                        TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('取消')),
                        FilledButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: const Text('撤回'))
                      ]));
          if (ok == true && mounted)
            await messages.recall(row.text('messageId'));
      }
    } catch (e) {
      if (mounted) toast(context, describeError(e));
    }
  }

  Widget history() {
    final pending = session.pendingFor(messages.id);
    final count = pending.length + messages.rows.length;
    if (count == 0) {
      if (messages.loading)
        return const Center(child: CircularProgressIndicator());
      if (messages.error != null) return const SizedBox.shrink();
      return const Center(
          child: SingleChildScrollView(child: Empty('还没有消息，打个招呼吧')));
    }
    return Stack(children: [
      ListView.builder(
          controller: scroll,
          reverse: true,
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          itemCount: count + 1,
          itemBuilder: (_, i) {
            if (i == count)
              return Center(
                  child: messages.hasMore
                      ? TextButton(
                          onPressed: messages.loading
                              ? null
                              : () => messages.load(older: true),
                          child: Text(messages.loading ? '加载中…' : '加载更早消息'))
                      : const SizedBox.shrink());
            final row = i < pending.length
                ? pending[i]
                : messages.rows[i - pending.length];
            return MessageBubble(
                session, row, chat.group, (point) => menu(row, point),
                key: ValueKey(row['messageId'] ?? row['clientMessageId']));
          }),
      if (messages.deferred)
        Positioned(
            bottom: 12,
            right: 16,
            child: FilledButton.tonalIcon(
                onPressed: latest,
                icon: const Icon(Icons.south_rounded, size: 16),
                label: const Text('查看最新消息'))),
    ]);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
      listenable: Listenable.merge([messages, session]),
      builder: (context, _) {
        checkPosition();
        final c = chat;
        final status = c.group
            ? '群聊 · ${c.text('groupNum')}  (${c.number('onlineCount')}/${c.number('memberCount')})'
            : '${c['online'] == true ? '● 在线' : '○ 离线'} · ${c.text('targetUserNum')}';
        return Scaffold(
            backgroundColor: paper,
            appBar: AppBar(
                backgroundColor: paper,
                automaticallyImplyLeading: false,
                leading: widget.embedded
                    ? null
                    : BackButton(onPressed: widget.onClose),
                shape: const Border(bottom: BorderSide(color: sand)),
                title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.text('title'),
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w800)),
                      Text(status,
                          style: TextStyle(
                              fontSize: 12,
                              color: c['online'] == true ? pine : muted,
                              fontWeight: FontWeight.normal)),
                    ]),
                actions: [
                  if (c.group)
                    IconButton(
                        tooltip: '群设置',
                        icon: const Icon(Icons.groups_outlined),
                        onPressed: () async {
                          final s = session;
                          final left = await Navigator.push<bool>(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      GroupDetails(s, c.text('groupId'))));
                          if (mounted && left == true) widget.onClose();
                        }),
                  IconButton(
                      tooltip: '刷新消息',
                      icon: const Icon(Icons.refresh_rounded),
                      onPressed: () {
                        latest();
                        messages.load();
                      }),
                  PopupMenuButton<String>(
                      onSelected: (value) async {
                        try {
                          await session.setPreference(c, value);
                        } catch (e) {
                          if (context.mounted) toast(context, describeError(e));
                        }
                      },
                      itemBuilder: (_) => [
                            PopupMenuItem(
                                value: 'pinned',
                                child: Text(
                                    c['pinned'] == true ? '取消置顶' : '置顶会话')),
                            PopupMenuItem(
                                value: 'muted',
                                child: Text(
                                    c['muted'] == true ? '取消免打扰' : '消息免打扰')),
                          ]),
                ]),
            body: SafeArea(
                top: false,
                child: Column(children: [
                  if (!session.im.ready)
                    Hint('实时消息连接中…', action: session.im.connect, label: '重连'),
                  if (messages.error != null)
                    Hint(messages.error!,
                        action: () =>
                            messages.load(older: messages.failedOlder)),
                  Expanded(child: history()),
                  ConstrainedBox(
                      constraints: BoxConstraints(
                          maxHeight: ((MediaQuery.sizeOf(context).height -
                                      MediaQuery.viewInsetsOf(context).bottom) *
                                  .54)
                              .clamp(100, 320)
                              .toDouble()),
                      child: SingleChildScrollView(
                          reverse: true,
                          child: ChatEditor(
                              session,
                              c,
                              session.recalled.contains(quote?['messageId'])
                                  ? null
                                  : quote,
                              () => setState(() => quote = null),
                              latest))),
                ])));
      });
}
