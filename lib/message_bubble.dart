import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'api.dart';
import 'session.dart';
import 'widgets.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble(this.session, this.message, this.group, this.onMenu,
      {super.key});
  final Session session;
  final Json message;
  final bool group;
  final void Function(Offset?) onMenu;

  bool get mine => message['senderId'] == session.userId;
  bool recalled(Json m) =>
      m['recalled'] == true || session.recalled.contains(m['messageId']);
  String get state {
    if (!mine) return '';
    if (message['localStatus'] != null) return message.text('localStatus');
    if (group) return '';
    if (message['read'] == true) return '已读';
    return message['delivered'] == true ? '已送达' : '已发送';
  }

  Widget image(BuildContext context, String url) {
    final source = Api.image(url);
    if (source == null) return const Text('[图片不可用]');
    return InkWell(
        onTap: () => showDialog<void>(
            context: context,
            useSafeArea: false,
            builder: (context) => Dialog.fullscreen(
                backgroundColor: const Color(0xff131716),
                child: Stack(children: [
                  Positioned.fill(
                      child: InteractiveViewer(
                          maxScale: 6,
                          child: Image.network(source,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => const Center(
                                  child: Text('图片不可用',
                                      style:
                                          TextStyle(color: Colors.white)))))),
                  const SafeArea(child: CloseButton(color: Colors.white)),
                ]))),
        child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: ConstrainedBox(
                constraints:
                    const BoxConstraints(maxWidth: 240, maxHeight: 220),
                child: Image.network(source,
                    cacheWidth: 600,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Text('[图片加载失败]')))));
  }

  Widget file(BuildContext context, Json content) {
    final kind = message.text('messageType').toLowerCase();
    final uri = Api.attachment(content.text('${kind}Url'));
    final name = content.text('fileName');
    final label = kind == 'audio'
        ? '语音 ${content.number('durationSeconds')}″'
        : kind == 'video'
            ? '视频'
            : '文件';
    return TextButton.icon(
        onPressed: uri == null
            ? null
            : () async {
                try {
                  if (await launchUrl(uri,
                      mode: LaunchMode.externalApplication)) return;
                } catch (_) {/* 设备没有可用的外部浏览器 */}
                if (context.mounted) toast(context, '无法打开附件');
              },
        icon: Icon(kind == 'audio'
            ? Icons.volume_up_outlined
            : kind == 'video'
                ? Icons.play_circle_outline
                : Icons.description_outlined),
        label: Text(name.isEmpty ? label : '$label · $name',
            maxLines: 2, overflow: TextOverflow.ellipsis));
  }

  @override
  Widget build(BuildContext context) {
    final body = message.text('messageText');
    final type = message.text('messageType');
    final name = message.text('senderName');
    if (recalled(message) || type == 'SYSTEM') {
      return Center(
          child: Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              decoration: BoxDecoration(
                  color: const Color(0xfff5f0e6),
                  borderRadius: BorderRadius.circular(24)),
              child: Text(
                  recalled(message)
                      ? '${mine ? '你' : group ? name : '对方'}撤回了一条消息'
                      : body,
                  style: const TextStyle(fontSize: 12, color: muted))));
    }
    final content = message['content'] is Json
        ? message['content'] as Json
        : <String, dynamic>{};
    final reply = message['replySummary'] as Json?;
    final uncertain = state == '未确认';
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
            textDirection: mine ? TextDirection.rtl : TextDirection.ltr,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Avatar(name, message.text('senderAvatarUrl'), size: 36),
              const SizedBox(width: 9),
              Flexible(
                  child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 520),
                      child: Column(
                          crossAxisAlignment: mine
                              ? CrossAxisAlignment.end
                              : CrossAxisAlignment.start,
                          children: [
                            if (group && !mine)
                              Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Text(name,
                                      style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold))),
                            GestureDetector(
                                onLongPress: () => onMenu(null),
                                onSecondaryTapUp: (d) =>
                                    onMenu(d.globalPosition),
                                child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 9),
                                    decoration: BoxDecoration(
                                        color: mine
                                            ? mint
                                            : const Color(0xfff3efe6),
                                        border: Border.all(
                                            color: mine
                                                ? const Color(0xffb8e5da)
                                                : const Color(0xffe4ddd0)),
                                        borderRadius: BorderRadius.circular(15)
                                            .copyWith(
                                                topLeft: Radius.circular(
                                                    mine ? 15 : 4),
                                                topRight: Radius.circular(
                                                    mine ? 4 : 15))),
                                    child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          if (reply != null ||
                                              message
                                                  .text('forwardMessageId')
                                                  .isNotEmpty)
                                            Container(
                                                padding: const EdgeInsets.only(
                                                    left: 8),
                                                margin: const EdgeInsets.only(
                                                    bottom: 5),
                                                decoration: const BoxDecoration(
                                                    border: Border(
                                                        left: BorderSide(
                                                            color: strong,
                                                            width: 3))),
                                                child: Text(
                                                    reply == null
                                                        ? '转发消息'
                                                        : recalled(reply)
                                                            ? '原消息已撤回'
                                                            : '${reply.text('senderName')}：${reply['messageText'] ?? '[附件]'}',
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                        fontSize: 12,
                                                        color: muted))),
                                          if (type == 'IMAGE' ||
                                              type == 'TEXT_AND_IMAGE')
                                            image(context,
                                                content.text('imageUrl')),
                                          if (['VIDEO', 'FILE', 'AUDIO']
                                              .contains(type))
                                            file(context, content),
                                          if (body.isNotEmpty)
                                            Text(body,
                                                style: TextStyle(
                                                    fontSize: 14,
                                                    height: 1.5,
                                                    color: mine
                                                        ? const Color(
                                                            0xff1e332e)
                                                        : ink)),
                                          if (body.isEmpty &&
                                              ![
                                                'VIDEO',
                                                'FILE',
                                                'AUDIO',
                                                'IMAGE',
                                                'TEXT_AND_IMAGE'
                                              ].contains(type))
                                            const Text('[暂不支持的消息]'),
                                        ]))),
                            const SizedBox(height: 3),
                            Wrap(spacing: 6, children: [
                              Text(stamp(message.text('serverTime')),
                                  style: const TextStyle(
                                      fontSize: 11, color: muted)),
                              if (state.isNotEmpty)
                                InkWell(
                                    onTap: uncertain
                                        ? () => session.checkMessage(
                                            message.text('clientMessageId'))
                                        : null,
                                    child:
                                        Text(uncertain ? '未确认 · 点击核对' : state,
                                            style: TextStyle(
                                                fontSize: 11,
                                                color: uncertain
                                                    ? danger
                                                    : state == '已读'
                                                        ? pine
                                                        : muted))),
                            ]),
                          ]))),
              const SizedBox(width: 32),
            ]));
  }
}
