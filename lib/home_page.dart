import 'package:flutter/material.dart';

import 'api.dart';
import 'session.dart';
import 'widgets.dart';

class HomePage extends StatefulWidget {
  const HomePage(this.session, this.logout, {super.key});
  final Session session;
  final Future<void> Function() logout;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Session get session => widget.session;
  int tab = 0;
  String filter = '';
  bool exiting = false;

  Future<void> confirmLogout() async {
    final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
              title: const Text('退出登录？'),
              content: const Text('下次打开时需要重新输入账号和密码。'),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: const Text('取消')),
                FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text('退出登录')),
              ],
            ));
    if (!mounted || confirmed != true) return;
    setState(() => exiting = true);
    await widget.logout();
  }

  Widget profile() {
    final me = session.me;
    return ListView(padding: const EdgeInsets.all(20), children: [
      Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: paper,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: sand),
          ),
          child: Column(children: [
            Avatar(me.text('username'), me.text('avatarUrl'), size: 76),
            const SizedBox(height: 16),
            Text(me.text('username'),
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SelectableText('编号 ${me.text('userNum')}',
                style: const TextStyle(color: muted)),
            const Divider(height: 40),
            Text(session.im.ready ? '消息服务已连接' : '消息服务连接中…',
                style: const TextStyle(color: pine)),
          ])),
      const SizedBox(height: 24),
      OutlinedButton(
          onPressed: exiting ? null : confirmLogout,
          child: Text(exiting ? '正在退出…' : '退出登录')),
      const SizedBox(height: 24),
      const Text('NovaRTC · AGPL-3.0',
          textAlign: TextAlign.center, style: TextStyle(color: muted)),
      const SelectableText('https://github.com/WispJing/NovaRTCApp',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: pine)),
    ]);
  }

  Widget directory() {
    final chats = tab == 0;
    final nameField = chats ? 'title' : 'username';
    final rows = (chats ? session.chats : session.contacts)
        .where((item) =>
            item.text(nameField).toLowerCase().contains(filter) ||
            item
                .text(chats ? 'lastMessage' : 'userNum')
                .toLowerCase()
                .contains(filter))
        .toList();
    return Column(children: [
      Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
          child: TextField(
            key: ValueKey(tab),
            onChanged: (value) =>
                setState(() => filter = value.trim().toLowerCase()),
            decoration: InputDecoration(
                hintText: chats ? '搜索会话' : '搜索昵称或编号',
                prefixIcon: const Icon(Icons.search_rounded),
                isDense: true),
          )),
      if (!chats && session.pending > 0)
        Text('收到 ${session.pending} 条待处理好友申请',
            style: const TextStyle(color: pine)),
      if (session.loading) const LinearProgressIndicator(),
      Expanded(
          child: RefreshIndicator(
              onRefresh: () => session.refresh(),
              child: ListView.builder(
                key: PageStorageKey(tab),
                physics: const AlwaysScrollableScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                itemCount: rows.isEmpty ? 1 : rows.length,
                itemBuilder: (context, i) {
                  if (rows.isEmpty) {
                    if (session.loading || session.error != null)
                      return const SizedBox.shrink();
                    return Empty(filter.isNotEmpty
                        ? '没有匹配结果'
                        : chats
                            ? '还没有会话'
                            : '还没有联系人');
                  }
                  final row = rows[i];
                  final title = row.text(nameField);
                  final count = row.number('unreadCount');
                  return ListTile(
                    leading: Avatar(title, row.text('avatarUrl'),
                        online: row.group ? null : row['online']),
                    title: Text(title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(row.text(chats ? 'lastMessage' : 'userNum'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: muted)),
                    trailing: !chats
                        ? null
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                                Text(stamp(row.text('lastMessageTime')),
                                    style: const TextStyle(
                                        color: muted, fontSize: 12)),
                                if (count > 0) Badge.count(count: count),
                              ]),
                  );
                },
              ))),
    ]);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
      listenable: session,
      builder: (context, _) => Scaffold(
            appBar: AppBar(title: Text(['消息', '联系人', '我的'][tab])),
            body: SafeArea(
                bottom: false,
                child: Column(children: [
                  if (!session.im.ready)
                    Hint('实时消息连接中…', action: session.im.connect, label: '重连'),
                  if (session.error != null && tab != 2)
                    Hint(session.error!, action: () => session.refresh()),
                  Expanded(child: tab == 2 ? profile() : directory()),
                ])),
            bottomNavigationBar: NavigationBar(
                selectedIndex: tab,
                onDestinationSelected: (value) {
                  if (value == tab) return;
                  FocusScope.of(context).unfocus();
                  setState(() {
                    tab = value;
                    filter = '';
                  });
                },
                destinations: [
                  NavigationDestination(
                      icon: Badge.count(
                          count: session.unread,
                          isLabelVisible: session.unread > 0,
                          child: const Icon(Icons.forum_outlined)),
                      label: '消息'),
                  NavigationDestination(
                      icon: Badge.count(
                          count: session.pending,
                          isLabelVisible: session.pending > 0,
                          child: const Icon(Icons.people_outline_rounded)),
                      label: '联系人'),
                  const NavigationDestination(
                      icon: Icon(Icons.person_outline_rounded), label: '我的'),
                ]),
          ));
}
