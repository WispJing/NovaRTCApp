import 'dart:async';
import 'dart:io';

import 'package:fixnum/fixnum.dart';
import 'package:uuid/uuid.dart';

import 'api.dart';
import 'proto/ChatMessage.pb.dart';

// 每个登录会话独占一条连接。关闭、退后台和重新连接都会使旧连接的回调失效。
class Realtime {
  Realtime(this.api, this.me, this.onState, this.onFrame);
  final Api api;
  final Json me;
  final void Function(bool) onState;
  final void Function(MsgBody) onFrame;
  WebSocket? _socket;
  Timer? _timer;
  int _generation = 0;
  int _attempt = 0;
  bool ready = false;

  void stop() {
    _generation++;
    _timer?.cancel();
    _socket?.close();
    _socket = null;
    ready = false;
  }

  Future<void> connect() async {
    stop();
    onState(false);
    final generation = _generation;
    void reconnect() {
      if (generation != _generation) return;
      stop();
      onState(false);
      if (_attempt < 10) _attempt++;
      _timer = Timer(Duration(seconds: 2 * _attempt), connect);
    }

    _timer = Timer(const Duration(seconds: 12), reconnect);
    try {
      final socket = await WebSocket.connect(Api.socket);
      if (generation != _generation) {
        await socket.close();
        return;
      }
      _socket = socket;
      var missed = 0;
      socket.listen((raw) {
        if (generation != _generation || raw is! List<int>) return;
        try {
          final frame = MsgBody.fromBuffer(raw);
          missed = 0;
          switch (frame.messageType) {
            case MessageType.AUTH:
              if (!frame.authMessage.success) {
                stop();
                api.onExpired?.call();
                return;
              }
              ready = true;
              _attempt = 0;
              _timer?.cancel();
              _timer = Timer.periodic(const Duration(seconds: 25), (_) {
                if (++missed > 2 || socket.readyState != WebSocket.open) {
                  reconnect();
                  return;
                }
                socket.add(MsgBody(
                        messageType: MessageType.PING,
                        pongPing: Ping(pingId: const Uuid().v4()))
                    .writeToBuffer());
              });
              onState(true);
            case MessageType.PING:
              socket.add(MsgBody(
                      messageType: MessageType.PONG,
                      pongResponse: Pong(pingId: frame.pongPing.pingId))
                  .writeToBuffer());
            case MessageType.PONG:
              break;
            default:
              if (ready) onFrame(frame);
          }
        } catch (_) {
          reconnect();
        }
      }, onDone: reconnect, onError: (Object _) => reconnect());
      socket.add(MsgBody(
              messageType: MessageType.AUTH,
              authMessage: Auth(userId: me.text('userId'), token: api.token))
          .writeToBuffer());
    } catch (_) {
      reconnect();
    }
  }

  String send(Json chat, String text) {
    if (!ready || _socket?.readyState != WebSocket.open) {
      throw const RequestError('正在重连，请稍后再发');
    }
    final id = const Uuid().v4();
    final chatId = chat.text('chatId');
    final frame = MsgBody(
      clientMessageId: id,
      messageType: MessageType.TEXT,
      textContent: TextContent(text: text),
      timestamp: Int64(DateTime.now().millisecondsSinceEpoch),
      sender: User(
          userId: me.text('userId'),
          username: me.text('username'),
          avatarUrl: me.text('avatarUrl')),
      isGroup: chat.group,
      singleChatInfo: chat.group
          ? null
          : SingleChatInfo(
              chatId: chatId,
              user1Id: me.text('userId'),
              user2Id: chat.text('targetUserId')),
      groupChatInfo: chat.group
          ? GroupChatInfo(chatId: chatId, groupId: chat.text('groupId'))
          : null,
    );
    _socket!.add(frame.writeToBuffer());
    return id;
  }
}
