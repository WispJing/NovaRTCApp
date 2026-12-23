import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'api.dart';
import 'session.dart';
import 'widgets.dart';

class ChatEditor extends StatefulWidget {
  const ChatEditor(
      this.session, this.chat, this.quote, this.onClear, this.onSent,
      {super.key});
  final Session session;
  final Json chat;
  final Json? quote;
  final VoidCallback onClear, onSent;
  @override
  State<ChatEditor> createState() => _ChatEditorState();
}

class _ChatEditorState extends State<ChatEditor> {
  String get id => widget.chat.text('chatId');
  late final input = TextEditingController(text: widget.session.drafts[id]);
  final focus = FocusNode();
  bool busy = false;
  XFile? file;
  String type = '';

  @override
  void dispose() {
    input.dispose();
    focus.dispose();
    super.dispose();
  }

  Future<void> choose(bool image) async {
    try {
      final next = await pickAttachment(imageOnly: image);
      if (next == null || !mounted) return;
      final length = await next.length();
      if (!mounted) return;
      if (length == 0 || length > 20 * 1024 * 1024)
        throw const RequestError('文件不能为空或超过 20 MB');
      setState(() {
        file = next;
        type = image
            ? 'image'
            : next.name.toLowerCase().endsWith('.mp4')
                ? 'video'
                : 'file';
      });
    } catch (e) {
      if (mounted) toast(context, e is RequestError ? e.message : '无法读取所选文件');
    }
  }

  Future<void> send() async {
    final text = input.text.trim();
    if (busy || (file == null && text.isEmpty)) return;
    final session = widget.session;
    if (!session.im.ready || widget.chat.silenced) return;
    final quote = widget.quote;
    setState(() => busy = true);
    try {
      final upload =
          file == null ? null : await session.api.upload(file!, type);
      if (!mounted || session.closed) return;
      if (quote != null && session.recalled.contains(quote['messageId'])) {
        throw const RequestError('引用的消息已撤回');
      }
      // 视频和普通文件没有文本字段，发送附件时保留原来的文字草稿。
      final withText = file == null || type == 'image';
      session.send(widget.chat, withText ? text : '',
          quote: quote, upload: upload);
      if (withText) {
        input.clear();
        session.drafts.remove(id);
      }
      file = null;
      widget.onClear();
      widget.onSent();
    } catch (e) {
      if (mounted) toast(context, describeError(e));
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> emoji() async {
    final value = await showModalBottomSheet<String>(
        context: context,
        showDragHandle: true,
        builder: (context) => SafeArea(
                child: GridView.extent(
                    maxCrossAxisExtent: 55,
                    shrinkWrap: true,
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    children: [
                  for (final symbol
                      in '😀 😄 😆 😂 🥹 😊 😍 🥰 😘 😋 😎 🤔 😅 🙃 😴 😭 😤 😱 🫡 🤗 👍 👏 🙌 🙏 🤝 👋 ❤️ 💚 🎉 ✨ 🌴 🍃 🏝️ ☕ 🍰 🐱'
                          .split(' '))
                    InkWell(
                        onTap: () => Navigator.pop(context, symbol),
                        child: Center(
                            child: Text(symbol,
                                style: const TextStyle(fontSize: 24)))),
                ])));
    if (!mounted || value == null) return;
    final range = input.selection.isValid
        ? input.selection
        : TextSelection.collapsed(offset: input.text.length);
    input.value = TextEditingValue(
        text: input.text.replaceRange(range.start, range.end, value),
        selection: TextSelection.collapsed(offset: range.start + value.length));
    widget.session.drafts[id] = input.text;
    focus.requestFocus();
  }

  Widget preview(IconData icon, String text, VoidCallback remove) =>
      Row(children: [
        Icon(icon, size: 16, color: muted),
        const SizedBox(width: 8),
        Expanded(
            child: Text(text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: muted, fontSize: 12))),
        IconButton(
            iconSize: 16,
            tooltip: '移除',
            onPressed: busy ? null : remove,
            icon: const Icon(Icons.close)),
      ]);

  @override
  Widget build(BuildContext context) {
    final quote = widget.quote;
    final enabled = !busy && widget.session.im.ready && !widget.chat.silenced;
    final wide = MediaQuery.sizeOf(context).width >= 760;
    return Container(
        decoration: const BoxDecoration(
            color: composer, border: Border(top: BorderSide(color: sand))),
        padding: const EdgeInsets.fromLTRB(12, 2, 12, 10),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          if (busy && file != null) const LinearProgressIndicator(),
          if (quote != null)
            preview(
                Icons.format_quote_rounded,
                '${quote.text('senderName')}：${quote['messageText'] ?? '[附件]'}',
                widget.onClear),
          if (file != null)
            preview(
                Icons.attachment,
                '${file!.name}${type == 'image' ? '' : ' · 文字将保留在草稿中'}',
                () => setState(() => file = null)),
          Row(children: [
            IconButton(
                tooltip: '表情',
                onPressed: busy ? null : emoji,
                icon: const Icon(Icons.sentiment_satisfied_alt)),
            IconButton(
                tooltip: '添加图片',
                onPressed: busy ? null : () => choose(true),
                icon: const Icon(Icons.image_outlined)),
            IconButton(
                tooltip: '发送文件或视频',
                onPressed: busy ? null : () => choose(false),
                icon: const Icon(Icons.folder_open_rounded)),
            if (wide)
              const Expanded(
                  child: Text('Enter 发送 / Shift+Enter 换行',
                      textAlign: TextAlign.end,
                      style: TextStyle(color: muted, fontSize: 12))),
          ]),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Expanded(
                child: Focus(
                    onKeyEvent: (_, event) {
                      if (event.logicalKey != LogicalKeyboardKey.enter ||
                          HardwareKeyboard.instance.isShiftPressed ||
                          !input.value.composing.isCollapsed)
                        return KeyEventResult.ignored;
                      if (event is KeyDownEvent && enabled) send();
                      return KeyEventResult.handled;
                    },
                    child: TextField(
                        controller: input,
                        focusNode: focus,
                        readOnly: busy,
                        minLines: wide ? 3 : 1,
                        maxLines: 5,
                        keyboardType: TextInputType.multiline,
                        onChanged: (text) => widget.session.drafts[id] = text,
                        decoration: InputDecoration(
                            hintText:
                                widget.chat.silenced ? '正在禁言，暂无法发送消息' : '输入消息…',
                            isDense: true,
                            contentPadding: const EdgeInsets.all(12),
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none)))),
            const SizedBox(width: 8),
            ValueListenableBuilder(
                valueListenable: input,
                builder: (_, value, child) => FilledButton(
                    style: FilledButton.styleFrom(
                        backgroundColor: primary,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: const Color(0xffefece4),
                        minimumSize: const Size(70, 42),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9))),
                    onPressed: enabled &&
                            (file != null || value.text.trim().isNotEmpty)
                        ? send
                        : null,
                    child: Text(busy ? '上传中' : '发送'))),
          ]),
        ]));
  }
}
