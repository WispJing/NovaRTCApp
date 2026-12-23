//
//  Generated code. Do not modify.
//  source: ChatMessage.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class MessageType extends $pb.ProtobufEnum {
  static const MessageType TEXT = MessageType._(0, _omitEnumNames ? '' : 'TEXT');
  static const MessageType IMAGE = MessageType._(1, _omitEnumNames ? '' : 'IMAGE');
  static const MessageType VIDEO = MessageType._(2, _omitEnumNames ? '' : 'VIDEO');
  static const MessageType AUDIO = MessageType._(3, _omitEnumNames ? '' : 'AUDIO');
  static const MessageType FILE = MessageType._(4, _omitEnumNames ? '' : 'FILE');
  static const MessageType TEXT_AND_IMAGE = MessageType._(5, _omitEnumNames ? '' : 'TEXT_AND_IMAGE');
  static const MessageType SYSTEM = MessageType._(6, _omitEnumNames ? '' : 'SYSTEM');
  static const MessageType PING = MessageType._(7, _omitEnumNames ? '' : 'PING');
  static const MessageType PONG = MessageType._(8, _omitEnumNames ? '' : 'PONG');
  static const MessageType AUTH = MessageType._(9, _omitEnumNames ? '' : 'AUTH');
  static const MessageType PRESENCE = MessageType._(10, _omitEnumNames ? '' : 'PRESENCE');
  static const MessageType FRIEND_REQUEST = MessageType._(11, _omitEnumNames ? '' : 'FRIEND_REQUEST');
  static const MessageType RECALL = MessageType._(12, _omitEnumNames ? '' : 'RECALL');
  static const MessageType DELIVERY_ACK = MessageType._(13, _omitEnumNames ? '' : 'DELIVERY_ACK');

  static const $core.List<MessageType> values = <MessageType> [
    TEXT,
    IMAGE,
    VIDEO,
    AUDIO,
    FILE,
    TEXT_AND_IMAGE,
    SYSTEM,
    PING,
    PONG,
    AUTH,
    PRESENCE,
    FRIEND_REQUEST,
    RECALL,
    DELIVERY_ACK,
  ];

  static final $core.Map<$core.int, MessageType> _byValue = $pb.ProtobufEnum.initByValue(values);
  static MessageType? valueOf($core.int value) => _byValue[value];

  const MessageType._($core.int v, $core.String n) : super(v, n);
}

class PresenceStatus extends $pb.ProtobufEnum {
  static const PresenceStatus ONLINE = PresenceStatus._(0, _omitEnumNames ? '' : 'ONLINE');
  static const PresenceStatus OFFLINE = PresenceStatus._(1, _omitEnumNames ? '' : 'OFFLINE');
  static const PresenceStatus BUSY = PresenceStatus._(2, _omitEnumNames ? '' : 'BUSY');
  static const PresenceStatus AWAY = PresenceStatus._(3, _omitEnumNames ? '' : 'AWAY');
  static const PresenceStatus INVISIBLE = PresenceStatus._(4, _omitEnumNames ? '' : 'INVISIBLE');

  static const $core.List<PresenceStatus> values = <PresenceStatus> [
    ONLINE,
    OFFLINE,
    BUSY,
    AWAY,
    INVISIBLE,
  ];

  static final $core.Map<$core.int, PresenceStatus> _byValue = $pb.ProtobufEnum.initByValue(values);
  static PresenceStatus? valueOf($core.int value) => _byValue[value];

  const PresenceStatus._($core.int v, $core.String n) : super(v, n);
}

class FriendRequestStatus extends $pb.ProtobufEnum {
  static const FriendRequestStatus FRIEND_REQUEST_PENDING = FriendRequestStatus._(0, _omitEnumNames ? '' : 'FRIEND_REQUEST_PENDING');
  static const FriendRequestStatus FRIEND_REQUEST_ACCEPTED = FriendRequestStatus._(1, _omitEnumNames ? '' : 'FRIEND_REQUEST_ACCEPTED');
  static const FriendRequestStatus FRIEND_REQUEST_REJECTED = FriendRequestStatus._(2, _omitEnumNames ? '' : 'FRIEND_REQUEST_REJECTED');
  static const FriendRequestStatus FRIEND_REQUEST_CANCELED = FriendRequestStatus._(3, _omitEnumNames ? '' : 'FRIEND_REQUEST_CANCELED');

  static const $core.List<FriendRequestStatus> values = <FriendRequestStatus> [
    FRIEND_REQUEST_PENDING,
    FRIEND_REQUEST_ACCEPTED,
    FRIEND_REQUEST_REJECTED,
    FRIEND_REQUEST_CANCELED,
  ];

  static final $core.Map<$core.int, FriendRequestStatus> _byValue = $pb.ProtobufEnum.initByValue(values);
  static FriendRequestStatus? valueOf($core.int value) => _byValue[value];

  const FriendRequestStatus._($core.int v, $core.String n) : super(v, n);
}

class FriendRequestEventType extends $pb.ProtobufEnum {
  static const FriendRequestEventType FRIEND_REQUEST_CREATED = FriendRequestEventType._(0, _omitEnumNames ? '' : 'FRIEND_REQUEST_CREATED');
  static const FriendRequestEventType FRIEND_REQUEST_UPDATED = FriendRequestEventType._(1, _omitEnumNames ? '' : 'FRIEND_REQUEST_UPDATED');

  static const $core.List<FriendRequestEventType> values = <FriendRequestEventType> [
    FRIEND_REQUEST_CREATED,
    FRIEND_REQUEST_UPDATED,
  ];

  static final $core.Map<$core.int, FriendRequestEventType> _byValue = $pb.ProtobufEnum.initByValue(values);
  static FriendRequestEventType? valueOf($core.int value) => _byValue[value];

  const FriendRequestEventType._($core.int v, $core.String n) : super(v, n);
}


const _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
