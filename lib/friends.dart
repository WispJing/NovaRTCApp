import 'package:flutter/material.dart';

import 'api.dart';
import 'session.dart';
import 'widgets.dart';

Future<void> addFriend(BuildContext context, Session session) async {
  final sent = await showDialog<bool>(
      context: context, builder: (_) => _AddFriend(session));
  if (sent == true && context.mounted) toast(context, '好友申请已发送');
}

class _AddFriend extends StatefulWidget {
  const _AddFriend(this.session);
  final Session session;
  @override
  State<_AddFriend> createState() => _AddFriendState();
}

class _AddFriendState extends State<_AddFriend> {
  final number = TextEditingController();
  late final note =
      TextEditingController(text: '你好，我是${widget.session.me.text('username')}');
  bool busy = false;
  String? error;
  @override
  void dispose() {
    number.dispose();
    note.dispose();
    super.dispose();
  }

  Future<void> send() async {
    final value = number.text.trim();
    if (value.isEmpty || busy) return;
    final session = widget.session;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await session.api.post('/contact/request/send',
          {'targetUserNum': value, 'requestMsg': note.text.trim()});
      session.refresh();
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted)
        setState(() {
          busy = false;
          error = describeError(e);
        });
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
          title: const Text('添加好友'),
          scrollable: true,
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(
                controller: number,
                autofocus: true,
                enabled: !busy,
                decoration: const InputDecoration(labelText: '对方的用户编号')),
            const SizedBox(height: 16),
            TextField(
                controller: note,
                maxLength: 100,
                maxLines: 2,
                enabled: !busy,
                decoration: const InputDecoration(labelText: '验证消息')),
            if (error != null)
              Text(error!, style: const TextStyle(color: danger)),
          ]),
          actions: [
            TextButton(
                onPressed: busy ? null : () => Navigator.pop(context),
                child: const Text('取消')),
            ValueListenableBuilder(
                valueListenable: number,
                builder: (_, v, child) => FilledButton(
                    onPressed: busy || v.text.trim().isEmpty ? null : send,
                    child: const Text('发送申请'))),
          ]);
}

class FriendRequests extends StatefulWidget {
  const FriendRequests(this.session, {super.key});
  final Session session;
  @override
  State<FriendRequests> createState() => _FriendRequestsState();
}

class _FriendRequestsState extends State<FriendRequests> {
  final busy = <String>{};
  Session get session => widget.session;
  static const statuses = {
    'ACCEPTED': '已同意',
    'REJECTED': '已拒绝',
    'CANCELED': '已取消',
    'PENDING': '等待验证'
  };
  Future<void> handle(String id, String action) async {
    if (busy.contains(id)) return;
    setState(() => busy.add(id));
    final s = session;
    try {
      await s.api
          .post('/contact/request/handle', {'requestId': id, 'status': action});
      if (mounted) toast(context, statuses[action]!);
    } catch (e) {
      if (mounted) toast(context, describeError(e));
    } finally {
      await s.refresh();
      if (mounted) setState(() => busy.remove(id));
    }
  }

  Widget entry(Json r) {
    final incoming = r['receiverId'] == session.userId;
    final key = incoming ? 'requester' : 'receiver';
    final id = r.text('requestId');
    final name = r.text('${key}Username');
    final waiting = r['status'] == 'PENDING';
    return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
            color: paper,
            border: Border.all(color: sand),
            borderRadius: BorderRadius.circular(16)),
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Avatar(name, r.text('${key}AvatarUrl'), size: 42),
            const SizedBox(width: 12),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(name,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text('${incoming ? '收到' : '发出'} · ${r.text('${key}UserNum')}',
                      style: const TextStyle(color: muted, fontSize: 12)),
                ])),
            Text(stamp(r.text('createdAt')),
                style: const TextStyle(color: muted, fontSize: 12))
          ]),
          if (r.text('requestMsg').isNotEmpty)
            Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(r.text('requestMsg'))),
          Wrap(
              alignment: WrapAlignment.end,
              spacing: 10,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                if (!waiting || !incoming)
                  Text(statuses[r['status']] ?? r.text('status'),
                      style: const TextStyle(color: muted)),
                if (waiting && incoming) ...[
                  TextButton(
                      onPressed: busy.contains(id)
                          ? null
                          : () => handle(id, 'REJECTED'),
                      child: const Text('拒绝')),
                  FilledButton.tonal(
                      onPressed: busy.contains(id)
                          ? null
                          : () => handle(id, 'ACCEPTED'),
                      child: const Text('同意')),
                ] else if (waiting)
                  TextButton(
                      onPressed: busy.contains(id)
                          ? null
                          : () => handle(id, 'CANCELED'),
                      child: const Text('取消申请')),
              ]),
        ]));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: const Text('新的朋友'), actions: [
        IconButton(
            onPressed: () => addFriend(context, session),
            tooltip: '添加好友',
            icon: const Icon(Icons.person_add_alt_1_outlined)),
      ]),
      body: SafeArea(
          child: Center(
              child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: ListenableBuilder(
                      listenable: session,
                      builder: (_, child) => RefreshIndicator(
                          onRefresh: () => session.refresh(),
                          child: ListView(
                              physics: const AlwaysScrollableScrollPhysics(),
                              children: [
                                if (session.error != null)
                                  Hint(session.error!,
                                      action: () => session.refresh()),
                                if (session.requests.isEmpty)
                                  const Empty('暂无好友申请'),
                                for (final request in session.requests)
                                  entry(request),
                              ])))))));
}
