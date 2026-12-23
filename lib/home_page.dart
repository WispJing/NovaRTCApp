import 'package:flutter/material.dart';

import 'api.dart';
import 'chat_page.dart';
import 'friends.dart';
import 'groups.dart';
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
  final search = TextEditingController();
  int tab = 0;
  bool exiting = false, uploading = false, opening = false;
  Json? current;
  static const titles = ['会话', '通讯录', '我的'];
  static const icons = [
    Icons.chat_bubble_outline_rounded,
    Icons.people_outline_rounded,
    Icons.person_outline_rounded
  ];

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  void select(int next) {
    if (tab == next) return;
    FocusScope.of(context).unfocus();
    setState(() {
      tab = next;
      search.clear();
      current = null;
    });
  }

  Future<void> openChat(Json item) async {
    if (opening) return;
    FocusScope.of(context).unfocus();
    final contact = tab == 1;
    try {
      Json chat = item;
      if (contact) {
        setState(() => opening = true);
        chat = await session.api
            .post('/contact/start', {'targetUserId': item['userId']}) as Json;
        if (!mounted || tab != 1 || session.closed) return;
        session.scheduleRefresh();
        select(0);
      }
      setState(() => current = chat);
    } catch (e) {
      if (mounted) toast(context, describeError(e));
    } finally {
      if (mounted && contact) setState(() => opening = false);
    }
  }

  Future<void> createGroup() async {
    final s = session;
    final created = await Navigator.push<Json>(
        context, MaterialPageRoute(builder: (_) => ChooseMembers(s)));
    if (!mounted || created == null || s.closed) return;
    select(0);
    setState(() => current = created);
  }

  Future<void> menu(Json chat, Offset? point) async {
    final choice = await actionsFor(
        context,
        {
          'pinned': (
            Icons.push_pin_outlined,
            chat['pinned'] == true ? '取消置顶' : '置顶会话'
          ),
          'muted': (
            Icons.notifications_off_outlined,
            chat['muted'] == true ? '取消免打扰' : '消息免打扰'
          ),
          if (chat.number('unreadCount') > 0)
            'read': (Icons.done_all_rounded, '标记至当前消息为已读'),
        },
        anchor: point);
    if (!mounted || choice == null) return;
    try {
      if (choice == 'read') {
        // 列表只提供 lastChatSeq，不能把菜单打开之后收到的消息一起标读。
        final seq = chat.number('lastChatSeq');
        if (seq <= 0) throw const RequestError('请进入会话确认最新消息');
        final page = await session.api.post('/chat/history/snapshot', {
          'chatId': chat['chatId'],
          'limit': 1,
          'beforeChatSeq': seq + 1,
        }) as Json;
        final rows = (page['records'] as List).cast<Json>();
        if (rows.isEmpty || rows.first.number('chatSeq') != seq)
          throw const RequestError('消息已变更，请刷新');
        if (!mounted || session.closed) return;
        await session.api.post('/chat/read/through', {
          'chatId': chat['chatId'],
          'throughMessageId': rows.first['messageId']
        });
        if (mounted) session.scheduleRefresh();
      } else {
        await session.setPreference(chat, choice);
      }
    } catch (e) {
      if (mounted) toast(context, describeError(e));
    }
  }

  Future<void> changeAvatar() async {
    setState(() => uploading = true);
    try {
      final file = await pickAttachment(imageOnly: true);
      if (!mounted || file == null) return;
      final upload = await session.api.upload(file, 'avatar');
      if (!mounted || session.closed) return;
      await session.updateAvatar(upload.text('fileId'));
      if (mounted) toast(context, '头像已更新');
    } catch (e) {
      if (mounted) toast(context, describeError(e));
    } finally {
      if (mounted) setState(() => uploading = false);
    }
  }

  Future<void> confirmLogout() async {
    final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
                title: const Text('退出登录？'),
                content: const Text('本次登录的草稿将被清空，下次打开时需要重新登录。'),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text('取消')),
                  FilledButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text('退出登录'))
                ]));
    if (!mounted || confirmed != true) return;
    setState(() => exiting = true);
    await widget.logout();
  }

  Widget profile() {
    final me = session.me;
    return Center(
        child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(padding: const EdgeInsets.all(20), children: [
              Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                      color: paper,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: sand)),
                  child: Column(children: [
                    Avatar(me.text('username'), me.text('avatarUrl'), size: 80),
                    TextButton(
                        onPressed: uploading ? null : changeAvatar,
                        child: Text(uploading ? '正在上传…' : '更换头像')),
                    Text(me.text('username'),
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold)),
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
            ])));
  }

  Widget tile(Json row) {
    final chat = tab == 0;
    final name = row.text(chat ? 'title' : 'username');
    final active = chat && current?['chatId'] == row['chatId'];
    final draft = active ? '' : session.drafts[row.text('chatId')] ?? '';
    return GestureDetector(
        onSecondaryTapUp: chat ? (d) => menu(row, d.globalPosition) : null,
        child: Material(
            color: active ? selected : cream,
            borderRadius: BorderRadius.circular(12),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
                onTap: () => openChat(row),
                onLongPress: chat ? () => menu(row, null) : null,
                child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(children: [
                      Avatar(name, row.text('avatarUrl'),
                          size: 42, online: row.group ? null : row['online']),
                      const SizedBox(width: 10),
                      Expanded(
                          child: Column(children: [
                        Row(children: [
                          Expanded(
                              child: Text(name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700))),
                          if (chat)
                            Text(stamp(row.text('lastMessageTime')),
                                style:
                                    const TextStyle(fontSize: 11, color: muted))
                        ]),
                        const SizedBox(height: 3),
                        Row(children: [
                          if (draft.isNotEmpty)
                            const Text('[草稿] ',
                                style: TextStyle(fontSize: 12, color: danger)),
                          Expanded(
                              child: Text(
                                  draft.isNotEmpty
                                      ? draft
                                      : row.text(
                                          chat ? 'lastMessage' : 'userNum'),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      fontSize: 12, color: muted))),
                          if (row['pinned'] == true)
                            const Icon(Icons.push_pin_outlined,
                                size: 14, color: pine),
                          if (row['muted'] == true)
                            const Icon(Icons.notifications_off_outlined,
                                size: 14, color: muted),
                          if (row.badgeCount > 0)
                            Badge.count(count: row.badgeCount)
                          else if (row.number('unreadCount') > 0)
                            const Badge(),
                        ]),
                      ])),
                    ])))));
  }

  Widget directory() {
    final chat = tab == 0;
    final filter = search.text.trim().toLowerCase();
    final matches = (chat ? session.chats : session.contacts).where((row) =>
        row.text(chat ? 'title' : 'username').toLowerCase().contains(filter) ||
        row
            .text(chat ? 'lastMessage' : 'userNum')
            .toLowerCase()
            .contains(filter));
    final rows = [
      ...matches.where((r) => r['pinned'] == true),
      ...matches.where((r) => r['pinned'] != true)
    ];
    return Column(children: [
      Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
          child: TextField(
              controller: search,
              onChanged: (_) => setState(() {}),
              style: const TextStyle(fontSize: 14),
              decoration: InputDecoration(
                  hintText: chat ? '搜索会话' : '搜索昵称或编号',
                  fillColor: inset,
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none),
                  prefixIcon: const Icon(Icons.search_rounded, size: 19),
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  suffixIcon: search.text.isEmpty
                      ? null
                      : IconButton(
                          tooltip: '清空',
                          onPressed: () => setState(search.clear),
                          icon: const Icon(Icons.close, size: 17))))),
      if (!chat) ...[
        ListTile(
            leading: const Icon(Icons.person_add_alt_rounded, color: pine),
            title: Row(children: [
              const Flexible(
                  child: Text('新的朋友',
                      maxLines: 1, overflow: TextOverflow.ellipsis)),
              const SizedBox(width: 8),
              if (session.pending > 0) Badge.count(count: session.pending)
            ]),
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => FriendRequests(session))),
            trailing: IconButton(
                tooltip: '添加好友',
                icon: const Icon(Icons.add_circle_outline),
                onPressed: () => addFriend(context, session))),
        ListTile(
            leading: const Icon(Icons.group_add_outlined, color: pine),
            title: const Text('发起群聊'),
            onTap: createGroup),
      ],
      if (session.loading || opening) const LinearProgressIndicator(),
      Expanded(
          child: RefreshIndicator(
              onRefresh: () => session.refresh(),
              child: ListView.builder(
                  key: PageStorageKey(tab),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  physics: const AlwaysScrollableScrollPhysics(),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  itemCount: rows.isEmpty ? 1 : rows.length,
                  itemBuilder: (_, i) {
                    if (rows.isNotEmpty) return tile(rows[i]);
                    if (session.loading || session.error != null)
                      return const SizedBox.shrink();
                    return Empty(filter.isNotEmpty
                        ? '没有匹配结果'
                        : chat
                            ? '暂无会话\n从通讯录选择一位好友开始聊天吧'
                            : '还没有联系人');
                  }))),
    ]);
  }

  Widget icon(int i) {
    final count = i == 0
        ? session.unread
        : i == 1
            ? session.pending
            : 0;
    final child = Icon(icons[i]);
    if (count > 0) return Badge.count(count: count, child: child);
    if (i == 0 && session.unreadDot) return Badge(child: child);
    return child;
  }

  Widget sidebar() => Column(children: [
        if (!session.im.ready && current == null)
          Hint('实时消息连接中…', action: session.im.connect, label: '重连'),
        if (session.error != null && tab != 2)
          Hint(session.error!, action: () => session.refresh()),
        Expanded(child: tab == 2 ? profile() : directory()),
      ]);

  @override
  Widget build(BuildContext context) => ListenableBuilder(
      listenable: session,
      builder: (context, _) {
        final wide = MediaQuery.sizeOf(context).width >= 760;
        final chat =
            session.removedChats.contains(current?['chatId']) ? null : current;
        final detail = chat == null
            ? null
            : ChatPage(session, chat,
                key: ValueKey(chat['chatId']),
                embedded: wide,
                onClose: () => setState(() => current = null));
        if (wide)
          return Scaffold(
              resizeToAvoidBottomInset: false,
              body: SafeArea(
                  child: Row(children: [
                NavigationRail(
                    backgroundColor: cream,
                    indicatorColor: selected,
                    selectedIndex: tab,
                    onDestinationSelected: select,
                    leading: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Text('N',
                            style: TextStyle(
                                color: primary,
                                fontSize: 28,
                                fontWeight: FontWeight.w900))),
                    destinations: [
                      for (var i = 0; i < 3; i++)
                        NavigationRailDestination(
                            icon: Tooltip(message: titles[i], child: icon(i)),
                            label: Text(titles[i]))
                    ]),
                const VerticalDivider(width: 1, color: sand),
                if (tab == 2)
                  Expanded(child: profile())
                else ...[
                  SizedBox(
                      width: MediaQuery.sizeOf(context).width < 940 ? 240 : 288,
                      child: sidebar()),
                  const VerticalDivider(width: 1, color: sand),
                  Expanded(
                      child: detail ??
                          ColoredBox(
                              color: paper,
                              child: Center(
                                  child: SingleChildScrollView(
                                      child: Empty(tab == 0
                                          ? '选择一个会话，开始聊天吧'
                                          : '选择好友发起聊天'))))),
                ],
              ])));
        if (detail != null)
          return PopScope(
              canPop: false,
              onPopInvokedWithResult: (didPop, result) {
                if (!didPop) setState(() => current = null);
              },
              child: detail);
        return Scaffold(
            appBar: AppBar(title: Text(titles[tab])),
            body: SafeArea(bottom: false, child: sidebar()),
            bottomNavigationBar: NavigationBar(
                selectedIndex: tab,
                onDestinationSelected: select,
                destinations: [
                  for (var i = 0; i < 3; i++)
                    NavigationDestination(icon: icon(i), label: titles[i]),
                ]));
      });
}
