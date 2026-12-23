//
//  Generated code. Do not modify.
//  source: ChatMessage.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use messageTypeDescriptor instead')
const MessageType$json = {
  '1': 'MessageType',
  '2': [
    {'1': 'TEXT', '2': 0},
    {'1': 'IMAGE', '2': 1},
    {'1': 'VIDEO', '2': 2},
    {'1': 'AUDIO', '2': 3},
    {'1': 'FILE', '2': 4},
    {'1': 'TEXT_AND_IMAGE', '2': 5},
    {'1': 'SYSTEM', '2': 6},
    {'1': 'PING', '2': 7},
    {'1': 'PONG', '2': 8},
    {'1': 'AUTH', '2': 9},
    {'1': 'PRESENCE', '2': 10},
    {'1': 'FRIEND_REQUEST', '2': 11},
    {'1': 'RECALL', '2': 12},
    {'1': 'DELIVERY_ACK', '2': 13},
  ],
};

/// Descriptor for `MessageType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List messageTypeDescriptor = $convert.base64Decode(
    'CgtNZXNzYWdlVHlwZRIICgRURVhUEAASCQoFSU1BR0UQARIJCgVWSURFTxACEgkKBUFVRElPEA'
    'MSCAoERklMRRAEEhIKDlRFWFRfQU5EX0lNQUdFEAUSCgoGU1lTVEVNEAYSCAoEUElORxAHEggK'
    'BFBPTkcQCBIICgRBVVRIEAkSDAoIUFJFU0VOQ0UQChISCg5GUklFTkRfUkVRVUVTVBALEgoKBl'
    'JFQ0FMTBAMEhAKDERFTElWRVJZX0FDSxAN');

@$core.Deprecated('Use presenceStatusDescriptor instead')
const PresenceStatus$json = {
  '1': 'PresenceStatus',
  '2': [
    {'1': 'ONLINE', '2': 0},
    {'1': 'OFFLINE', '2': 1},
    {'1': 'BUSY', '2': 2},
    {'1': 'AWAY', '2': 3},
    {'1': 'INVISIBLE', '2': 4},
  ],
};

/// Descriptor for `PresenceStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List presenceStatusDescriptor = $convert.base64Decode(
    'Cg5QcmVzZW5jZVN0YXR1cxIKCgZPTkxJTkUQABILCgdPRkZMSU5FEAESCAoEQlVTWRACEggKBE'
    'FXQVkQAxINCglJTlZJU0lCTEUQBA==');

@$core.Deprecated('Use friendRequestStatusDescriptor instead')
const FriendRequestStatus$json = {
  '1': 'FriendRequestStatus',
  '2': [
    {'1': 'FRIEND_REQUEST_PENDING', '2': 0},
    {'1': 'FRIEND_REQUEST_ACCEPTED', '2': 1},
    {'1': 'FRIEND_REQUEST_REJECTED', '2': 2},
    {'1': 'FRIEND_REQUEST_CANCELED', '2': 3},
  ],
};

/// Descriptor for `FriendRequestStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List friendRequestStatusDescriptor = $convert.base64Decode(
    'ChNGcmllbmRSZXF1ZXN0U3RhdHVzEhoKFkZSSUVORF9SRVFVRVNUX1BFTkRJTkcQABIbChdGUk'
    'lFTkRfUkVRVUVTVF9BQ0NFUFRFRBABEhsKF0ZSSUVORF9SRVFVRVNUX1JFSkVDVEVEEAISGwoX'
    'RlJJRU5EX1JFUVVFU1RfQ0FOQ0VMRUQQAw==');

@$core.Deprecated('Use friendRequestEventTypeDescriptor instead')
const FriendRequestEventType$json = {
  '1': 'FriendRequestEventType',
  '2': [
    {'1': 'FRIEND_REQUEST_CREATED', '2': 0},
    {'1': 'FRIEND_REQUEST_UPDATED', '2': 1},
  ],
};

/// Descriptor for `FriendRequestEventType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List friendRequestEventTypeDescriptor = $convert.base64Decode(
    'ChZGcmllbmRSZXF1ZXN0RXZlbnRUeXBlEhoKFkZSSUVORF9SRVFVRVNUX0NSRUFURUQQABIaCh'
    'ZGUklFTkRfUkVRVUVTVF9VUERBVEVEEAE=');

@$core.Deprecated('Use userDescriptor instead')
const User$json = {
  '1': 'User',
  '2': [
    {'1': 'user_id', '3': 1, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'username', '3': 2, '4': 1, '5': 9, '10': 'username'},
    {'1': 'avatar_url', '3': 3, '4': 1, '5': 9, '10': 'avatarUrl'},
  ],
};

/// Descriptor for `User`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userDescriptor = $convert.base64Decode(
    'CgRVc2VyEhcKB3VzZXJfaWQYASABKAlSBnVzZXJJZBIaCgh1c2VybmFtZRgCIAEoCVIIdXNlcm'
    '5hbWUSHQoKYXZhdGFyX3VybBgDIAEoCVIJYXZhdGFyVXJs');

@$core.Deprecated('Use imageContentDescriptor instead')
const ImageContent$json = {
  '1': 'ImageContent',
  '2': [
    {'1': 'image_url', '3': 1, '4': 1, '5': 9, '10': 'imageUrl'},
    {'1': 'image_description', '3': 2, '4': 1, '5': 9, '10': 'imageDescription'},
  ],
};

/// Descriptor for `ImageContent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List imageContentDescriptor = $convert.base64Decode(
    'CgxJbWFnZUNvbnRlbnQSGwoJaW1hZ2VfdXJsGAEgASgJUghpbWFnZVVybBIrChFpbWFnZV9kZX'
    'NjcmlwdGlvbhgCIAEoCVIQaW1hZ2VEZXNjcmlwdGlvbg==');

@$core.Deprecated('Use textContentDescriptor instead')
const TextContent$json = {
  '1': 'TextContent',
  '2': [
    {'1': 'text', '3': 1, '4': 1, '5': 9, '10': 'text'},
  ],
};

/// Descriptor for `TextContent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List textContentDescriptor = $convert.base64Decode(
    'CgtUZXh0Q29udGVudBISCgR0ZXh0GAEgASgJUgR0ZXh0');

@$core.Deprecated('Use textAndImageContentDescriptor instead')
const TextAndImageContent$json = {
  '1': 'TextAndImageContent',
  '2': [
    {'1': 'text_content', '3': 1, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.TextContent', '10': 'textContent'},
    {'1': 'image_content', '3': 2, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.ImageContent', '10': 'imageContent'},
  ],
};

/// Descriptor for `TextAndImageContent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List textAndImageContentDescriptor = $convert.base64Decode(
    'ChNUZXh0QW5kSW1hZ2VDb250ZW50ElcKDHRleHRfY29udGVudBgBIAEoCzI0LmlvLmdpdGh1Yi'
    '54aWFvdGFuZy5ub3ZhcnRjLnNlcnZlci5wcm90by5UZXh0Q29udGVudFILdGV4dENvbnRlbnQS'
    'WgoNaW1hZ2VfY29udGVudBgCIAEoCzI1LmlvLmdpdGh1Yi54aWFvdGFuZy5ub3ZhcnRjLnNlcn'
    'Zlci5wcm90by5JbWFnZUNvbnRlbnRSDGltYWdlQ29udGVudA==');

@$core.Deprecated('Use fileContentDescriptor instead')
const FileContent$json = {
  '1': 'FileContent',
  '2': [
    {'1': 'file_url', '3': 1, '4': 1, '5': 9, '10': 'fileUrl'},
    {'1': 'file_name', '3': 2, '4': 1, '5': 9, '10': 'fileName'},
    {'1': 'file_size', '3': 3, '4': 1, '5': 3, '10': 'fileSize'},
    {'1': 'content_type', '3': 4, '4': 1, '5': 9, '10': 'contentType'},
  ],
};

/// Descriptor for `FileContent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List fileContentDescriptor = $convert.base64Decode(
    'CgtGaWxlQ29udGVudBIZCghmaWxlX3VybBgBIAEoCVIHZmlsZVVybBIbCglmaWxlX25hbWUYAi'
    'ABKAlSCGZpbGVOYW1lEhsKCWZpbGVfc2l6ZRgDIAEoA1IIZmlsZVNpemUSIQoMY29udGVudF90'
    'eXBlGAQgASgJUgtjb250ZW50VHlwZQ==');

@$core.Deprecated('Use videoContentDescriptor instead')
const VideoContent$json = {
  '1': 'VideoContent',
  '2': [
    {'1': 'video_url', '3': 1, '4': 1, '5': 9, '10': 'videoUrl'},
    {'1': 'file_name', '3': 2, '4': 1, '5': 9, '10': 'fileName'},
    {'1': 'file_size', '3': 3, '4': 1, '5': 3, '10': 'fileSize'},
  ],
};

/// Descriptor for `VideoContent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List videoContentDescriptor = $convert.base64Decode(
    'CgxWaWRlb0NvbnRlbnQSGwoJdmlkZW9fdXJsGAEgASgJUgh2aWRlb1VybBIbCglmaWxlX25hbW'
    'UYAiABKAlSCGZpbGVOYW1lEhsKCWZpbGVfc2l6ZRgDIAEoA1IIZmlsZVNpemU=');

@$core.Deprecated('Use audioContentDescriptor instead')
const AudioContent$json = {
  '1': 'AudioContent',
  '2': [
    {'1': 'audio_url', '3': 1, '4': 1, '5': 9, '10': 'audioUrl'},
    {'1': 'file_name', '3': 2, '4': 1, '5': 9, '10': 'fileName'},
    {'1': 'file_size', '3': 3, '4': 1, '5': 3, '10': 'fileSize'},
    {'1': 'duration_seconds', '3': 4, '4': 1, '5': 3, '10': 'durationSeconds'},
  ],
};

/// Descriptor for `AudioContent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List audioContentDescriptor = $convert.base64Decode(
    'CgxBdWRpb0NvbnRlbnQSGwoJYXVkaW9fdXJsGAEgASgJUghhdWRpb1VybBIbCglmaWxlX25hbW'
    'UYAiABKAlSCGZpbGVOYW1lEhsKCWZpbGVfc2l6ZRgDIAEoA1IIZmlsZVNpemUSKQoQZHVyYXRp'
    'b25fc2Vjb25kcxgEIAEoA1IPZHVyYXRpb25TZWNvbmRz');

@$core.Deprecated('Use recallContentDescriptor instead')
const RecallContent$json = {
  '1': 'RecallContent',
  '2': [
    {'1': 'recall_message_id', '3': 1, '4': 1, '5': 9, '10': 'recallMessageId'},
    {'1': 'operator_id', '3': 2, '4': 1, '5': 9, '10': 'operatorId'},
  ],
};

/// Descriptor for `RecallContent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List recallContentDescriptor = $convert.base64Decode(
    'Cg1SZWNhbGxDb250ZW50EioKEXJlY2FsbF9tZXNzYWdlX2lkGAEgASgJUg9yZWNhbGxNZXNzYW'
    'dlSWQSHwoLb3BlcmF0b3JfaWQYAiABKAlSCm9wZXJhdG9ySWQ=');

@$core.Deprecated('Use deliveryAckDescriptor instead')
const DeliveryAck$json = {
  '1': 'DeliveryAck',
  '2': [
    {'1': 'chat_id', '3': 1, '4': 1, '5': 9, '10': 'chatId'},
    {'1': 'message_ids', '3': 2, '4': 3, '5': 9, '10': 'messageIds'},
  ],
};

/// Descriptor for `DeliveryAck`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deliveryAckDescriptor = $convert.base64Decode(
    'CgtEZWxpdmVyeUFjaxIXCgdjaGF0X2lkGAEgASgJUgZjaGF0SWQSHwoLbWVzc2FnZV9pZHMYAi'
    'ADKAlSCm1lc3NhZ2VJZHM=');

@$core.Deprecated('Use presenceDescriptor instead')
const Presence$json = {
  '1': 'Presence',
  '2': [
    {'1': 'user_id', '3': 1, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'status', '3': 2, '4': 1, '5': 14, '6': '.io.github.xiaotang.novartc.server.proto.PresenceStatus', '10': 'status'},
    {'1': 'last_active_at', '3': 3, '4': 1, '5': 3, '10': 'lastActiveAt'},
    {'1': 'client_type', '3': 4, '4': 1, '5': 9, '10': 'clientType'},
    {'1': 'device_id', '3': 5, '4': 1, '5': 9, '10': 'deviceId'},
    {'1': 'is_broadcast', '3': 6, '4': 1, '5': 8, '10': 'isBroadcast'},
    {'1': 'message', '3': 7, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `Presence`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List presenceDescriptor = $convert.base64Decode(
    'CghQcmVzZW5jZRIXCgd1c2VyX2lkGAEgASgJUgZ1c2VySWQSTwoGc3RhdHVzGAIgASgOMjcuaW'
    '8uZ2l0aHViLnhpYW90YW5nLm5vdmFydGMuc2VydmVyLnByb3RvLlByZXNlbmNlU3RhdHVzUgZz'
    'dGF0dXMSJAoObGFzdF9hY3RpdmVfYXQYAyABKANSDGxhc3RBY3RpdmVBdBIfCgtjbGllbnRfdH'
    'lwZRgEIAEoCVIKY2xpZW50VHlwZRIbCglkZXZpY2VfaWQYBSABKAlSCGRldmljZUlkEiEKDGlz'
    'X2Jyb2FkY2FzdBgGIAEoCFILaXNCcm9hZGNhc3QSGAoHbWVzc2FnZRgHIAEoCVIHbWVzc2FnZQ'
    '==');

@$core.Deprecated('Use friendRequestEventDescriptor instead')
const FriendRequestEvent$json = {
  '1': 'FriendRequestEvent',
  '2': [
    {'1': 'request_id', '3': 1, '4': 1, '5': 9, '10': 'requestId'},
    {'1': 'requester_id', '3': 2, '4': 1, '5': 9, '10': 'requesterId'},
    {'1': 'receiver_id', '3': 3, '4': 1, '5': 9, '10': 'receiverId'},
    {'1': 'status', '3': 4, '4': 1, '5': 14, '6': '.io.github.xiaotang.novartc.server.proto.FriendRequestStatus', '10': 'status'},
    {'1': 'request_msg', '3': 5, '4': 1, '5': 9, '10': 'requestMsg'},
    {'1': 'created_at', '3': 6, '4': 1, '5': 3, '10': 'createdAt'},
    {'1': 'handled_at', '3': 7, '4': 1, '5': 3, '10': 'handledAt'},
    {'1': 'handler_id', '3': 8, '4': 1, '5': 9, '10': 'handlerId'},
    {'1': 'event_type', '3': 9, '4': 1, '5': 14, '6': '.io.github.xiaotang.novartc.server.proto.FriendRequestEventType', '10': 'eventType'},
    {'1': 'unread', '3': 10, '4': 1, '5': 8, '10': 'unread'},
  ],
};

/// Descriptor for `FriendRequestEvent`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List friendRequestEventDescriptor = $convert.base64Decode(
    'ChJGcmllbmRSZXF1ZXN0RXZlbnQSHQoKcmVxdWVzdF9pZBgBIAEoCVIJcmVxdWVzdElkEiEKDH'
    'JlcXVlc3Rlcl9pZBgCIAEoCVILcmVxdWVzdGVySWQSHwoLcmVjZWl2ZXJfaWQYAyABKAlSCnJl'
    'Y2VpdmVySWQSVAoGc3RhdHVzGAQgASgOMjwuaW8uZ2l0aHViLnhpYW90YW5nLm5vdmFydGMuc2'
    'VydmVyLnByb3RvLkZyaWVuZFJlcXVlc3RTdGF0dXNSBnN0YXR1cxIfCgtyZXF1ZXN0X21zZxgF'
    'IAEoCVIKcmVxdWVzdE1zZxIdCgpjcmVhdGVkX2F0GAYgASgDUgljcmVhdGVkQXQSHQoKaGFuZG'
    'xlZF9hdBgHIAEoA1IJaGFuZGxlZEF0Eh0KCmhhbmRsZXJfaWQYCCABKAlSCWhhbmRsZXJJZBJe'
    'CgpldmVudF90eXBlGAkgASgOMj8uaW8uZ2l0aHViLnhpYW90YW5nLm5vdmFydGMuc2VydmVyLn'
    'Byb3RvLkZyaWVuZFJlcXVlc3RFdmVudFR5cGVSCWV2ZW50VHlwZRIWCgZ1bnJlYWQYCiABKAhS'
    'BnVucmVhZA==');

@$core.Deprecated('Use mentionSpanDescriptor instead')
const MentionSpan$json = {
  '1': 'MentionSpan',
  '2': [
    {'1': 'start', '3': 1, '4': 1, '5': 5, '10': 'start'},
    {'1': 'length', '3': 2, '4': 1, '5': 5, '10': 'length'},
    {'1': 'user_id', '3': 3, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'all', '3': 4, '4': 1, '5': 8, '10': 'all'},
  ],
};

/// Descriptor for `MentionSpan`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mentionSpanDescriptor = $convert.base64Decode(
    'CgtNZW50aW9uU3BhbhIUCgVzdGFydBgBIAEoBVIFc3RhcnQSFgoGbGVuZ3RoGAIgASgFUgZsZW'
    '5ndGgSFwoHdXNlcl9pZBgDIAEoCVIGdXNlcklkEhAKA2FsbBgEIAEoCFIDYWxs');

@$core.Deprecated('Use msgBodyDescriptor instead')
const MsgBody$json = {
  '1': 'MsgBody',
  '2': [
    {'1': 'message_id', '3': 1, '4': 1, '5': 9, '10': 'messageId'},
    {'1': 'message_type', '3': 2, '4': 1, '5': 14, '6': '.io.github.xiaotang.novartc.server.proto.MessageType', '10': 'messageType'},
    {'1': 'sender', '3': 3, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.User', '10': 'sender'},
    {'1': 'timestamp', '3': 4, '4': 1, '5': 3, '10': 'timestamp'},
    {'1': 'is_group', '3': 5, '4': 1, '5': 8, '10': 'isGroup'},
    {'1': 'single_chat_info', '3': 6, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.SingleChatInfo', '10': 'singleChatInfo'},
    {'1': 'group_chat_info', '3': 7, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.GroupChatInfo', '10': 'groupChatInfo'},
    {'1': 'client_message_id', '3': 20, '4': 1, '5': 9, '10': 'clientMessageId'},
    {'1': 'reply_message_id', '3': 21, '4': 1, '5': 9, '10': 'replyMessageId'},
    {'1': 'forward_message_id', '3': 22, '4': 1, '5': 9, '10': 'forwardMessageId'},
    {'1': 'mention_user_ids', '3': 23, '4': 3, '5': 9, '10': 'mentionUserIds'},
    {'1': 'mention_all', '3': 24, '4': 1, '5': 8, '10': 'mentionAll'},
    {'1': 'mention_spans', '3': 25, '4': 3, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.MentionSpan', '10': 'mentionSpans'},
    {'1': 'text_content', '3': 8, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.TextContent', '9': 0, '10': 'textContent'},
    {'1': 'image_content', '3': 9, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.ImageContent', '9': 0, '10': 'imageContent'},
    {'1': 'text_and_image_content', '3': 10, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.TextAndImageContent', '9': 0, '10': 'textAndImageContent'},
    {'1': 'pong_ping', '3': 11, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.Ping', '9': 0, '10': 'pongPing'},
    {'1': 'pong_response', '3': 12, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.Pong', '9': 0, '10': 'pongResponse'},
    {'1': 'auth_message', '3': 13, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.Auth', '9': 0, '10': 'authMessage'},
    {'1': 'presence_message', '3': 14, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.Presence', '9': 0, '10': 'presenceMessage'},
    {'1': 'friend_request_event', '3': 15, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.FriendRequestEvent', '9': 0, '10': 'friendRequestEvent'},
    {'1': 'file_content', '3': 16, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.FileContent', '9': 0, '10': 'fileContent'},
    {'1': 'video_content', '3': 17, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.VideoContent', '9': 0, '10': 'videoContent'},
    {'1': 'audio_content', '3': 18, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.AudioContent', '9': 0, '10': 'audioContent'},
    {'1': 'recall_content', '3': 19, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.RecallContent', '9': 0, '10': 'recallContent'},
    {'1': 'delivery_ack', '3': 26, '4': 1, '5': 11, '6': '.io.github.xiaotang.novartc.server.proto.DeliveryAck', '9': 0, '10': 'deliveryAck'},
  ],
  '8': [
    {'1': 'content'},
  ],
};

/// Descriptor for `MsgBody`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List msgBodyDescriptor = $convert.base64Decode(
    'CgdNc2dCb2R5Eh0KCm1lc3NhZ2VfaWQYASABKAlSCW1lc3NhZ2VJZBJXCgxtZXNzYWdlX3R5cG'
    'UYAiABKA4yNC5pby5naXRodWIueGlhb3Rhbmcubm92YXJ0Yy5zZXJ2ZXIucHJvdG8uTWVzc2Fn'
    'ZVR5cGVSC21lc3NhZ2VUeXBlEkUKBnNlbmRlchgDIAEoCzItLmlvLmdpdGh1Yi54aWFvdGFuZy'
    '5ub3ZhcnRjLnNlcnZlci5wcm90by5Vc2VyUgZzZW5kZXISHAoJdGltZXN0YW1wGAQgASgDUgl0'
    'aW1lc3RhbXASGQoIaXNfZ3JvdXAYBSABKAhSB2lzR3JvdXASYQoQc2luZ2xlX2NoYXRfaW5mbx'
    'gGIAEoCzI3LmlvLmdpdGh1Yi54aWFvdGFuZy5ub3ZhcnRjLnNlcnZlci5wcm90by5TaW5nbGVD'
    'aGF0SW5mb1IOc2luZ2xlQ2hhdEluZm8SXgoPZ3JvdXBfY2hhdF9pbmZvGAcgASgLMjYuaW8uZ2'
    'l0aHViLnhpYW90YW5nLm5vdmFydGMuc2VydmVyLnByb3RvLkdyb3VwQ2hhdEluZm9SDWdyb3Vw'
    'Q2hhdEluZm8SKgoRY2xpZW50X21lc3NhZ2VfaWQYFCABKAlSD2NsaWVudE1lc3NhZ2VJZBIoCh'
    'ByZXBseV9tZXNzYWdlX2lkGBUgASgJUg5yZXBseU1lc3NhZ2VJZBIsChJmb3J3YXJkX21lc3Nh'
    'Z2VfaWQYFiABKAlSEGZvcndhcmRNZXNzYWdlSWQSKAoQbWVudGlvbl91c2VyX2lkcxgXIAMoCV'
    'IObWVudGlvblVzZXJJZHMSHwoLbWVudGlvbl9hbGwYGCABKAhSCm1lbnRpb25BbGwSWQoNbWVu'
    'dGlvbl9zcGFucxgZIAMoCzI0LmlvLmdpdGh1Yi54aWFvdGFuZy5ub3ZhcnRjLnNlcnZlci5wcm'
    '90by5NZW50aW9uU3BhblIMbWVudGlvblNwYW5zElkKDHRleHRfY29udGVudBgIIAEoCzI0Lmlv'
    'LmdpdGh1Yi54aWFvdGFuZy5ub3ZhcnRjLnNlcnZlci5wcm90by5UZXh0Q29udGVudEgAUgt0ZX'
    'h0Q29udGVudBJcCg1pbWFnZV9jb250ZW50GAkgASgLMjUuaW8uZ2l0aHViLnhpYW90YW5nLm5v'
    'dmFydGMuc2VydmVyLnByb3RvLkltYWdlQ29udGVudEgAUgxpbWFnZUNvbnRlbnQScwoWdGV4dF'
    '9hbmRfaW1hZ2VfY29udGVudBgKIAEoCzI8LmlvLmdpdGh1Yi54aWFvdGFuZy5ub3ZhcnRjLnNl'
    'cnZlci5wcm90by5UZXh0QW5kSW1hZ2VDb250ZW50SABSE3RleHRBbmRJbWFnZUNvbnRlbnQSTA'
    'oJcG9uZ19waW5nGAsgASgLMi0uaW8uZ2l0aHViLnhpYW90YW5nLm5vdmFydGMuc2VydmVyLnBy'
    'b3RvLlBpbmdIAFIIcG9uZ1BpbmcSVAoNcG9uZ19yZXNwb25zZRgMIAEoCzItLmlvLmdpdGh1Yi'
    '54aWFvdGFuZy5ub3ZhcnRjLnNlcnZlci5wcm90by5Qb25nSABSDHBvbmdSZXNwb25zZRJSCgxh'
    'dXRoX21lc3NhZ2UYDSABKAsyLS5pby5naXRodWIueGlhb3Rhbmcubm92YXJ0Yy5zZXJ2ZXIucH'
    'JvdG8uQXV0aEgAUgthdXRoTWVzc2FnZRJeChBwcmVzZW5jZV9tZXNzYWdlGA4gASgLMjEuaW8u'
    'Z2l0aHViLnhpYW90YW5nLm5vdmFydGMuc2VydmVyLnByb3RvLlByZXNlbmNlSABSD3ByZXNlbm'
    'NlTWVzc2FnZRJvChRmcmllbmRfcmVxdWVzdF9ldmVudBgPIAEoCzI7LmlvLmdpdGh1Yi54aWFv'
    'dGFuZy5ub3ZhcnRjLnNlcnZlci5wcm90by5GcmllbmRSZXF1ZXN0RXZlbnRIAFISZnJpZW5kUm'
    'VxdWVzdEV2ZW50ElkKDGZpbGVfY29udGVudBgQIAEoCzI0LmlvLmdpdGh1Yi54aWFvdGFuZy5u'
    'b3ZhcnRjLnNlcnZlci5wcm90by5GaWxlQ29udGVudEgAUgtmaWxlQ29udGVudBJcCg12aWRlb1'
    '9jb250ZW50GBEgASgLMjUuaW8uZ2l0aHViLnhpYW90YW5nLm5vdmFydGMuc2VydmVyLnByb3Rv'
    'LlZpZGVvQ29udGVudEgAUgx2aWRlb0NvbnRlbnQSXAoNYXVkaW9fY29udGVudBgSIAEoCzI1Lm'
    'lvLmdpdGh1Yi54aWFvdGFuZy5ub3ZhcnRjLnNlcnZlci5wcm90by5BdWRpb0NvbnRlbnRIAFIM'
    'YXVkaW9Db250ZW50El8KDnJlY2FsbF9jb250ZW50GBMgASgLMjYuaW8uZ2l0aHViLnhpYW90YW'
    '5nLm5vdmFydGMuc2VydmVyLnByb3RvLlJlY2FsbENvbnRlbnRIAFINcmVjYWxsQ29udGVudBJZ'
    'CgxkZWxpdmVyeV9hY2sYGiABKAsyNC5pby5naXRodWIueGlhb3Rhbmcubm92YXJ0Yy5zZXJ2ZX'
    'IucHJvdG8uRGVsaXZlcnlBY2tIAFILZGVsaXZlcnlBY2tCCQoHY29udGVudA==');

@$core.Deprecated('Use groupChatInfoDescriptor instead')
const GroupChatInfo$json = {
  '1': 'GroupChatInfo',
  '2': [
    {'1': 'chat_id', '3': 1, '4': 1, '5': 9, '10': 'chatId'},
    {'1': 'group_id', '3': 2, '4': 1, '5': 9, '10': 'groupId'},
  ],
};

/// Descriptor for `GroupChatInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List groupChatInfoDescriptor = $convert.base64Decode(
    'Cg1Hcm91cENoYXRJbmZvEhcKB2NoYXRfaWQYASABKAlSBmNoYXRJZBIZCghncm91cF9pZBgCIA'
    'EoCVIHZ3JvdXBJZA==');

@$core.Deprecated('Use singleChatInfoDescriptor instead')
const SingleChatInfo$json = {
  '1': 'SingleChatInfo',
  '2': [
    {'1': 'chat_id', '3': 1, '4': 1, '5': 9, '10': 'chatId'},
    {'1': 'user1_id', '3': 2, '4': 1, '5': 9, '10': 'user1Id'},
    {'1': 'user2_id', '3': 3, '4': 1, '5': 9, '10': 'user2Id'},
  ],
};

/// Descriptor for `SingleChatInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List singleChatInfoDescriptor = $convert.base64Decode(
    'Cg5TaW5nbGVDaGF0SW5mbxIXCgdjaGF0X2lkGAEgASgJUgZjaGF0SWQSGQoIdXNlcjFfaWQYAi'
    'ABKAlSB3VzZXIxSWQSGQoIdXNlcjJfaWQYAyABKAlSB3VzZXIySWQ=');

@$core.Deprecated('Use pingDescriptor instead')
const Ping$json = {
  '1': 'Ping',
  '2': [
    {'1': 'ping_id', '3': 1, '4': 1, '5': 9, '10': 'pingId'},
    {'1': 'message', '3': 2, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `Ping`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pingDescriptor = $convert.base64Decode(
    'CgRQaW5nEhcKB3BpbmdfaWQYASABKAlSBnBpbmdJZBIYCgdtZXNzYWdlGAIgASgJUgdtZXNzYW'
    'dl');

@$core.Deprecated('Use pongDescriptor instead')
const Pong$json = {
  '1': 'Pong',
  '2': [
    {'1': 'ping_id', '3': 1, '4': 1, '5': 9, '10': 'pingId'},
    {'1': 'message', '3': 2, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `Pong`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pongDescriptor = $convert.base64Decode(
    'CgRQb25nEhcKB3BpbmdfaWQYASABKAlSBnBpbmdJZBIYCgdtZXNzYWdlGAIgASgJUgdtZXNzYW'
    'dl');

@$core.Deprecated('Use authDescriptor instead')
const Auth$json = {
  '1': 'Auth',
  '2': [
    {'1': 'user_id', '3': 1, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'token', '3': 2, '4': 1, '5': 9, '10': 'token'},
    {'1': 'success', '3': 3, '4': 1, '5': 8, '10': 'success'},
    {'1': 'message', '3': 4, '4': 1, '5': 9, '10': 'message'},
    {'1': 'delivery_ack_supported', '3': 5, '4': 1, '5': 8, '10': 'deliveryAckSupported'},
  ],
};

/// Descriptor for `Auth`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List authDescriptor = $convert.base64Decode(
    'CgRBdXRoEhcKB3VzZXJfaWQYASABKAlSBnVzZXJJZBIUCgV0b2tlbhgCIAEoCVIFdG9rZW4SGA'
    'oHc3VjY2VzcxgDIAEoCFIHc3VjY2VzcxIYCgdtZXNzYWdlGAQgASgJUgdtZXNzYWdlEjQKFmRl'
    'bGl2ZXJ5X2Fja19zdXBwb3J0ZWQYBSABKAhSFGRlbGl2ZXJ5QWNrU3VwcG9ydGVk');

@$core.Deprecated('Use readStatusDescriptor instead')
const ReadStatus$json = {
  '1': 'ReadStatus',
  '2': [
    {'1': 'message_id', '3': 1, '4': 1, '5': 9, '10': 'messageId'},
    {'1': 'user_id', '3': 2, '4': 1, '5': 9, '10': 'userId'},
    {'1': 'read_at', '3': 3, '4': 1, '5': 9, '10': 'readAt'},
  ],
};

/// Descriptor for `ReadStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readStatusDescriptor = $convert.base64Decode(
    'CgpSZWFkU3RhdHVzEh0KCm1lc3NhZ2VfaWQYASABKAlSCW1lc3NhZ2VJZBIXCgd1c2VyX2lkGA'
    'IgASgJUgZ1c2VySWQSFwoHcmVhZF9hdBgDIAEoCVIGcmVhZEF0');

