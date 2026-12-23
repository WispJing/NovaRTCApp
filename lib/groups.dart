import 'package:flutter/material.dart';

import 'api.dart';
import 'session.dart';
import 'widgets.dart';

// 建群与邀请共用联系人选择器。邀请时排除本群已有成员。
class ChooseMembers extends StatefulWidget {
  const ChooseMembers(this.session, {this.group, super.key});
  final Session session;
  final Json? group;
  @override
  State<ChooseMembers> createState() => _ChooseMembersState();
}

class _ChooseMembersState extends State<ChooseMembers> {
  final ids = <String>{};
  final title = TextEditingController();
  String filter = '';
  bool busy = false;
  bool get creating => widget.group == null;
  late final existing = {
    for (final m in (widget.group?['members'] as List? ?? [])) m['userId']
  };
  @override
  void dispose() {
    title.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    final session = widget.session;
    final name = title.text.trim();
    if (creating && name.isEmpty) {
      toast(context, '请填写群名称');
      return;
    }
    setState(() => busy = true);
    try {
      final result =
          await session.api.post(creating ? '/group/create' : '/group/invite', {
        if (creating)
          'groupName': name
        else
          'groupId': widget.group!['groupId'],
        'userIds': ids.toList(),
      });
      session.scheduleRefresh();
      if (!mounted || session.closed) return;
      Navigator.pop<Json>(
          context,
          creating
              ? <String, dynamic>{
                  'chatType': 'group',
                  'chatId': result['chatId'],
                  'groupId': result['groupId'],
                  'title': name,
                  'role': 'OWNER',
                  'memberCount': ids.length + 1,
                }
              : widget.group);
    } catch (e) {
      if (mounted) {
        setState(() => busy = false);
        toast(context, describeError(e));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final rows = widget.session.contacts
        .where((c) =>
            !existing.contains(c['userId']) &&
            '${c['username']} ${c['userNum']}'.toLowerCase().contains(filter))
        .toList();
    return Scaffold(
        appBar: AppBar(title: Text(creating ? '发起群聊' : '邀请好友')),
        body: SafeArea(
            child: Center(
                child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (creating)
                                TextField(
                                    controller: title,
                                    maxLength: 255,
                                    enabled: !busy,
                                    decoration: const InputDecoration(
                                        labelText: '群名称')),
                              TextField(
                                  onChanged: (v) => setState(
                                      () => filter = v.trim().toLowerCase()),
                                  decoration: const InputDecoration(
                                      prefixIcon: Icon(Icons.search),
                                      hintText: '搜索好友')),
                              Expanded(
                                  child: ListView.builder(
                                      itemCount: rows.isEmpty ? 1 : rows.length,
                                      itemBuilder: (_, i) {
                                        if (rows.isEmpty)
                                          return const Empty('没有可邀请的好友');
                                        final c = rows[i];
                                        final id = c.text('userId');
                                        return CheckboxListTile(
                                            secondary: Avatar(
                                                c.text('username'),
                                                c.text('avatarUrl'),
                                                size: 38),
                                            title: Text(c.text('username')),
                                            subtitle: Text(c.text('userNum')),
                                            value: ids.contains(id),
                                            onChanged: busy
                                                ? null
                                                : (v) {
                                                    if (v == true &&
                                                        ids.length >= 200)
                                                      return toast(context,
                                                          '一次最多邀请 200 位好友');
                                                    setState(() {
                                                      if (v == true) {
                                                        ids.add(id);
                                                      } else {
                                                        ids.remove(id);
                                                      }
                                                    });
                                                  });
                                      })),
                              FilledButton(
                                  onPressed:
                                      busy || ids.isEmpty ? null : submit,
                                  child: Text(
                                      '${creating ? '创建群聊' : '邀请加入'}（${ids.length}）')),
                            ]))))));
  }
}

class GroupDetails extends StatefulWidget {
  const GroupDetails(this.session, this.groupId, {super.key});
  final Session session;
  final String groupId;
  @override
  State<GroupDetails> createState() => _GroupDetailsState();
}

class _GroupDetailsState extends State<GroupDetails> {
  Json? data;
  String? error;
  bool busy = false;
  bool get owner => data?['role'] == 'OWNER';
  bool get manager => owner || data?['role'] == 'ADMIN';
  @override
  void initState() {
    super.initState();
    refresh();
  }

  Future<void> refresh() async {
    if (busy) return;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      data = await widget.session.api
          .post('/group/detail', {'groupId': widget.groupId}) as Json;
    } catch (e) {
      data = null;
      error = describeError(e);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> change(String action, Json fields, {String? confirm}) async {
    if (busy) return;
    if (confirm != null) {
      final ok = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
                  title: const Text('确认操作'),
                  content: Text(confirm),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('取消')),
                    FilledButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text('确认'))
                  ]));
      if (!mounted || ok != true || busy) return;
    }
    final s = widget.session;
    setState(() => busy = true);
    try {
      await s.api
          .post('/group/$action', {'groupId': widget.groupId, ...fields});
      s.scheduleRefresh();
      if (!mounted) return;
      if (action == 'leave' || action == 'dissolve') {
        Navigator.pop(context, true);
        return;
      }
    } catch (e) {
      if (mounted) toast(context, describeError(e));
    }
    if (mounted) {
      busy = false;
      await refresh();
    }
  }

  Future<void> announcement() async {
    var text = data!.text('announcement');
    final result = await showDialog<String>(
        context: context,
        builder: (context) => AlertDialog(
                scrollable: true,
                title: const Text('编辑群公告'),
                content: TextFormField(
                    initialValue: text,
                    maxLength: 5000,
                    minLines: 3,
                    maxLines: 6,
                    onChanged: (v) => text = v),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('取消')),
                  FilledButton(
                      onPressed: () => Navigator.pop(context, text.trim()),
                      child: const Text('保存'))
                ]));
    if (mounted && result != null)
      await change('announcement', {'announcement': result});
  }

  bool silenced(Json m) =>
      DateTime.tryParse(m.text('muteUntil'))?.isAfter(DateTime.now()) ?? false;

  Future<void> manage(Json user) async {
    final mutedNow = silenced(user);
    final admin = user['role'] == 'ADMIN';
    final options = <String, MenuChoice>{
      'mute': (Icons.mic_off_outlined, mutedNow ? '解除禁言' : '禁言 1 小时'),
      if (owner) 'role': (Icons.shield_outlined, admin ? '取消管理员' : '设为管理员'),
      if (owner) 'transfer': (Icons.swap_horiz, '转让群主'),
      'remove': (Icons.person_remove_outlined, '移出群聊'),
    };
    final action = await actionsFor(context, options);
    if (!mounted || action == null) return;
    await change(
        action,
        {
          'userId': user['userId'],
          if (action == 'role') 'role': admin ? 'MEMBER' : 'ADMIN',
          if (action == 'mute')
            'muteUntil': mutedNow
                ? null
                : DateTime.now()
                    .toUtc()
                    .add(const Duration(hours: 1))
                    .toIso8601String(),
        },
        confirm:
            '对 ${user.text('username')}（${user.text('userNum')}）执行「${options[action]!.$2}」？');
  }

  Widget member(Json m) {
    final canManage = manager &&
        m['userId'] != widget.session.userId &&
        m['role'] != 'OWNER' &&
        (owner || m['role'] == 'MEMBER');
    final role =
        switch (m['role']) { 'OWNER' => '群主', 'ADMIN' => '管理员', _ => '成员' };
    return ListTile(
        leading: Avatar(m.text('username'), m.text('avatarUrl'), size: 40),
        title: Text(m.text('username')),
        subtitle:
            Text('${m.text('userNum')} · $role${silenced(m) ? ' · 禁言中' : ''}'),
        trailing: canManage
            ? IconButton(
                tooltip: '管理成员',
                onPressed: busy ? null : () => manage(m),
                icon: const Icon(Icons.more_horiz))
            : null);
  }

  @override
  Widget build(BuildContext context) {
    final group = data;
    final users = (group?['members'] as List? ?? []).cast<Json>();
    return Scaffold(
        appBar:
            AppBar(title: Text(group?.text('groupName') ?? '群设置'), actions: [
          IconButton(
              tooltip: '刷新',
              onPressed: busy ? null : refresh,
              icon: const Icon(Icons.refresh))
        ]),
        body: SafeArea(
            child: Center(
                child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 580),
                    child:
                        ListView(padding: const EdgeInsets.all(12), children: [
                      if (busy) const LinearProgressIndicator(),
                      if (error != null) Hint(error!, action: refresh),
                      if (group != null) ...[
                        ListTile(
                            tileColor: paper,
                            leading: const Icon(Icons.campaign_outlined,
                                color: pine),
                            title: const Text('群公告'),
                            subtitle: Text(group.text('announcement').isEmpty
                                ? '暂无公告'
                                : group.text('announcement')),
                            trailing: manager
                                ? IconButton(
                                    tooltip: '编辑公告',
                                    icon: const Icon(Icons.edit_outlined),
                                    onPressed: busy ? null : announcement)
                                : null),
                        if (manager)
                          SwitchListTile(
                              title: const Text('全员禁言'),
                              value: group['muteAll'] == true,
                              onChanged: busy
                                  ? null
                                  : (v) => change('mute-all', {'muteAll': v},
                                      confirm: v
                                          ? '开启全员禁言？群主和管理员仍可发言。'
                                          : '解除全员禁言？')),
                        ListTile(
                            title: Text('群成员（${users.length}）'),
                            trailing: manager
                                ? IconButton(
                                    tooltip: '邀请好友',
                                    icon: const Icon(Icons.person_add_alt),
                                    onPressed: busy
                                        ? null
                                        : () async {
                                            final added =
                                                await Navigator.push<Json>(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (_) =>
                                                            ChooseMembers(
                                                                widget.session,
                                                                group: group)));
                                            if (added != null && mounted)
                                              refresh();
                                          })
                                : null),
                        for (final m in users) member(m),
                        const Divider(),
                        TextButton(
                            onPressed: busy
                                ? null
                                : () => change(owner ? 'dissolve' : 'leave', {},
                                    confirm: owner
                                        ? '确定解散该群？所有成员都将失去访问权限，操作不可恢复。'
                                        : '确定退出该群聊？'),
                            child: Text(owner ? '解散群聊' : '退出群聊',
                                style: const TextStyle(color: danger))),
                      ],
                    ])))));
  }
}
