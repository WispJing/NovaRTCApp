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

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'ChatMessage.pbenum.dart';

export 'ChatMessage.pbenum.dart';

class User extends $pb.GeneratedMessage {
  factory User({
    $core.String? userId,
    $core.String? username,
    $core.String? avatarUrl,
  }) {
    final $result = create();
    if (userId != null) {
      $result.userId = userId;
    }
    if (username != null) {
      $result.username = username;
    }
    if (avatarUrl != null) {
      $result.avatarUrl = avatarUrl;
    }
    return $result;
  }
  User._() : super();
  factory User.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory User.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'User', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'userId')
    ..aOS(2, _omitFieldNames ? '' : 'username')
    ..aOS(3, _omitFieldNames ? '' : 'avatarUrl')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  User clone() => User()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  User copyWith(void Function(User) updates) => super.copyWith((message) => updates(message as User)) as User;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static User create() => User._();
  User createEmptyInstance() => create();
  static $pb.PbList<User> createRepeated() => $pb.PbList<User>();
  @$core.pragma('dart2js:noInline')
  static User getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<User>(create);
  static User? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get username => $_getSZ(1);
  @$pb.TagNumber(2)
  set username($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasUsername() => $_has(1);
  @$pb.TagNumber(2)
  void clearUsername() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get avatarUrl => $_getSZ(2);
  @$pb.TagNumber(3)
  set avatarUrl($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasAvatarUrl() => $_has(2);
  @$pb.TagNumber(3)
  void clearAvatarUrl() => clearField(3);
}

class ImageContent extends $pb.GeneratedMessage {
  factory ImageContent({
    $core.String? imageUrl,
    $core.String? imageDescription,
  }) {
    final $result = create();
    if (imageUrl != null) {
      $result.imageUrl = imageUrl;
    }
    if (imageDescription != null) {
      $result.imageDescription = imageDescription;
    }
    return $result;
  }
  ImageContent._() : super();
  factory ImageContent.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ImageContent.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ImageContent', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'imageUrl')
    ..aOS(2, _omitFieldNames ? '' : 'imageDescription')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ImageContent clone() => ImageContent()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ImageContent copyWith(void Function(ImageContent) updates) => super.copyWith((message) => updates(message as ImageContent)) as ImageContent;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ImageContent create() => ImageContent._();
  ImageContent createEmptyInstance() => create();
  static $pb.PbList<ImageContent> createRepeated() => $pb.PbList<ImageContent>();
  @$core.pragma('dart2js:noInline')
  static ImageContent getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ImageContent>(create);
  static ImageContent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get imageUrl => $_getSZ(0);
  @$pb.TagNumber(1)
  set imageUrl($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasImageUrl() => $_has(0);
  @$pb.TagNumber(1)
  void clearImageUrl() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get imageDescription => $_getSZ(1);
  @$pb.TagNumber(2)
  set imageDescription($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasImageDescription() => $_has(1);
  @$pb.TagNumber(2)
  void clearImageDescription() => clearField(2);
}

class TextContent extends $pb.GeneratedMessage {
  factory TextContent({
    $core.String? text,
  }) {
    final $result = create();
    if (text != null) {
      $result.text = text;
    }
    return $result;
  }
  TextContent._() : super();
  factory TextContent.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TextContent.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TextContent', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'text')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TextContent clone() => TextContent()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TextContent copyWith(void Function(TextContent) updates) => super.copyWith((message) => updates(message as TextContent)) as TextContent;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TextContent create() => TextContent._();
  TextContent createEmptyInstance() => create();
  static $pb.PbList<TextContent> createRepeated() => $pb.PbList<TextContent>();
  @$core.pragma('dart2js:noInline')
  static TextContent getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TextContent>(create);
  static TextContent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get text => $_getSZ(0);
  @$pb.TagNumber(1)
  set text($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(1)
  void clearText() => clearField(1);
}

class TextAndImageContent extends $pb.GeneratedMessage {
  factory TextAndImageContent({
    TextContent? textContent,
    ImageContent? imageContent,
  }) {
    final $result = create();
    if (textContent != null) {
      $result.textContent = textContent;
    }
    if (imageContent != null) {
      $result.imageContent = imageContent;
    }
    return $result;
  }
  TextAndImageContent._() : super();
  factory TextAndImageContent.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TextAndImageContent.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TextAndImageContent', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..aOM<TextContent>(1, _omitFieldNames ? '' : 'textContent', subBuilder: TextContent.create)
    ..aOM<ImageContent>(2, _omitFieldNames ? '' : 'imageContent', subBuilder: ImageContent.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TextAndImageContent clone() => TextAndImageContent()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TextAndImageContent copyWith(void Function(TextAndImageContent) updates) => super.copyWith((message) => updates(message as TextAndImageContent)) as TextAndImageContent;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TextAndImageContent create() => TextAndImageContent._();
  TextAndImageContent createEmptyInstance() => create();
  static $pb.PbList<TextAndImageContent> createRepeated() => $pb.PbList<TextAndImageContent>();
  @$core.pragma('dart2js:noInline')
  static TextAndImageContent getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TextAndImageContent>(create);
  static TextAndImageContent? _defaultInstance;

  @$pb.TagNumber(1)
  TextContent get textContent => $_getN(0);
  @$pb.TagNumber(1)
  set textContent(TextContent v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasTextContent() => $_has(0);
  @$pb.TagNumber(1)
  void clearTextContent() => clearField(1);
  @$pb.TagNumber(1)
  TextContent ensureTextContent() => $_ensure(0);

  @$pb.TagNumber(2)
  ImageContent get imageContent => $_getN(1);
  @$pb.TagNumber(2)
  set imageContent(ImageContent v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasImageContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearImageContent() => clearField(2);
  @$pb.TagNumber(2)
  ImageContent ensureImageContent() => $_ensure(1);
}

class FileContent extends $pb.GeneratedMessage {
  factory FileContent({
    $core.String? fileUrl,
    $core.String? fileName,
    $fixnum.Int64? fileSize,
    $core.String? contentType,
  }) {
    final $result = create();
    if (fileUrl != null) {
      $result.fileUrl = fileUrl;
    }
    if (fileName != null) {
      $result.fileName = fileName;
    }
    if (fileSize != null) {
      $result.fileSize = fileSize;
    }
    if (contentType != null) {
      $result.contentType = contentType;
    }
    return $result;
  }
  FileContent._() : super();
  factory FileContent.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory FileContent.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'FileContent', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'fileUrl')
    ..aOS(2, _omitFieldNames ? '' : 'fileName')
    ..aInt64(3, _omitFieldNames ? '' : 'fileSize')
    ..aOS(4, _omitFieldNames ? '' : 'contentType')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  FileContent clone() => FileContent()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  FileContent copyWith(void Function(FileContent) updates) => super.copyWith((message) => updates(message as FileContent)) as FileContent;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static FileContent create() => FileContent._();
  FileContent createEmptyInstance() => create();
  static $pb.PbList<FileContent> createRepeated() => $pb.PbList<FileContent>();
  @$core.pragma('dart2js:noInline')
  static FileContent getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FileContent>(create);
  static FileContent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get fileUrl => $_getSZ(0);
  @$pb.TagNumber(1)
  set fileUrl($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasFileUrl() => $_has(0);
  @$pb.TagNumber(1)
  void clearFileUrl() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get fileName => $_getSZ(1);
  @$pb.TagNumber(2)
  set fileName($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasFileName() => $_has(1);
  @$pb.TagNumber(2)
  void clearFileName() => clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get fileSize => $_getI64(2);
  @$pb.TagNumber(3)
  set fileSize($fixnum.Int64 v) { $_setInt64(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasFileSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearFileSize() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get contentType => $_getSZ(3);
  @$pb.TagNumber(4)
  set contentType($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasContentType() => $_has(3);
  @$pb.TagNumber(4)
  void clearContentType() => clearField(4);
}

class VideoContent extends $pb.GeneratedMessage {
  factory VideoContent({
    $core.String? videoUrl,
    $core.String? fileName,
    $fixnum.Int64? fileSize,
  }) {
    final $result = create();
    if (videoUrl != null) {
      $result.videoUrl = videoUrl;
    }
    if (fileName != null) {
      $result.fileName = fileName;
    }
    if (fileSize != null) {
      $result.fileSize = fileSize;
    }
    return $result;
  }
  VideoContent._() : super();
  factory VideoContent.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory VideoContent.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'VideoContent', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'videoUrl')
    ..aOS(2, _omitFieldNames ? '' : 'fileName')
    ..aInt64(3, _omitFieldNames ? '' : 'fileSize')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  VideoContent clone() => VideoContent()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  VideoContent copyWith(void Function(VideoContent) updates) => super.copyWith((message) => updates(message as VideoContent)) as VideoContent;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static VideoContent create() => VideoContent._();
  VideoContent createEmptyInstance() => create();
  static $pb.PbList<VideoContent> createRepeated() => $pb.PbList<VideoContent>();
  @$core.pragma('dart2js:noInline')
  static VideoContent getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<VideoContent>(create);
  static VideoContent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get videoUrl => $_getSZ(0);
  @$pb.TagNumber(1)
  set videoUrl($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasVideoUrl() => $_has(0);
  @$pb.TagNumber(1)
  void clearVideoUrl() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get fileName => $_getSZ(1);
  @$pb.TagNumber(2)
  set fileName($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasFileName() => $_has(1);
  @$pb.TagNumber(2)
  void clearFileName() => clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get fileSize => $_getI64(2);
  @$pb.TagNumber(3)
  set fileSize($fixnum.Int64 v) { $_setInt64(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasFileSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearFileSize() => clearField(3);
}

class AudioContent extends $pb.GeneratedMessage {
  factory AudioContent({
    $core.String? audioUrl,
    $core.String? fileName,
    $fixnum.Int64? fileSize,
    $fixnum.Int64? durationSeconds,
  }) {
    final $result = create();
    if (audioUrl != null) {
      $result.audioUrl = audioUrl;
    }
    if (fileName != null) {
      $result.fileName = fileName;
    }
    if (fileSize != null) {
      $result.fileSize = fileSize;
    }
    if (durationSeconds != null) {
      $result.durationSeconds = durationSeconds;
    }
    return $result;
  }
  AudioContent._() : super();
  factory AudioContent.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AudioContent.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AudioContent', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'audioUrl')
    ..aOS(2, _omitFieldNames ? '' : 'fileName')
    ..aInt64(3, _omitFieldNames ? '' : 'fileSize')
    ..aInt64(4, _omitFieldNames ? '' : 'durationSeconds')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AudioContent clone() => AudioContent()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AudioContent copyWith(void Function(AudioContent) updates) => super.copyWith((message) => updates(message as AudioContent)) as AudioContent;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AudioContent create() => AudioContent._();
  AudioContent createEmptyInstance() => create();
  static $pb.PbList<AudioContent> createRepeated() => $pb.PbList<AudioContent>();
  @$core.pragma('dart2js:noInline')
  static AudioContent getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AudioContent>(create);
  static AudioContent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get audioUrl => $_getSZ(0);
  @$pb.TagNumber(1)
  set audioUrl($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAudioUrl() => $_has(0);
  @$pb.TagNumber(1)
  void clearAudioUrl() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get fileName => $_getSZ(1);
  @$pb.TagNumber(2)
  set fileName($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasFileName() => $_has(1);
  @$pb.TagNumber(2)
  void clearFileName() => clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get fileSize => $_getI64(2);
  @$pb.TagNumber(3)
  set fileSize($fixnum.Int64 v) { $_setInt64(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasFileSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearFileSize() => clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get durationSeconds => $_getI64(3);
  @$pb.TagNumber(4)
  set durationSeconds($fixnum.Int64 v) { $_setInt64(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasDurationSeconds() => $_has(3);
  @$pb.TagNumber(4)
  void clearDurationSeconds() => clearField(4);
}

class RecallContent extends $pb.GeneratedMessage {
  factory RecallContent({
    $core.String? recallMessageId,
    $core.String? operatorId,
  }) {
    final $result = create();
    if (recallMessageId != null) {
      $result.recallMessageId = recallMessageId;
    }
    if (operatorId != null) {
      $result.operatorId = operatorId;
    }
    return $result;
  }
  RecallContent._() : super();
  factory RecallContent.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RecallContent.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RecallContent', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'recallMessageId')
    ..aOS(2, _omitFieldNames ? '' : 'operatorId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RecallContent clone() => RecallContent()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RecallContent copyWith(void Function(RecallContent) updates) => super.copyWith((message) => updates(message as RecallContent)) as RecallContent;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RecallContent create() => RecallContent._();
  RecallContent createEmptyInstance() => create();
  static $pb.PbList<RecallContent> createRepeated() => $pb.PbList<RecallContent>();
  @$core.pragma('dart2js:noInline')
  static RecallContent getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RecallContent>(create);
  static RecallContent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get recallMessageId => $_getSZ(0);
  @$pb.TagNumber(1)
  set recallMessageId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasRecallMessageId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRecallMessageId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get operatorId => $_getSZ(1);
  @$pb.TagNumber(2)
  set operatorId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasOperatorId() => $_has(1);
  @$pb.TagNumber(2)
  void clearOperatorId() => clearField(2);
}

/// 仅服务端通知原发送者；按消息确认，不能把最大序号当成连续送达水位。
class DeliveryAck extends $pb.GeneratedMessage {
  factory DeliveryAck({
    $core.String? chatId,
    $core.Iterable<$core.String>? messageIds,
  }) {
    final $result = create();
    if (chatId != null) {
      $result.chatId = chatId;
    }
    if (messageIds != null) {
      $result.messageIds.addAll(messageIds);
    }
    return $result;
  }
  DeliveryAck._() : super();
  factory DeliveryAck.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory DeliveryAck.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DeliveryAck', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'chatId')
    ..pPS(2, _omitFieldNames ? '' : 'messageIds')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  DeliveryAck clone() => DeliveryAck()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  DeliveryAck copyWith(void Function(DeliveryAck) updates) => super.copyWith((message) => updates(message as DeliveryAck)) as DeliveryAck;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeliveryAck create() => DeliveryAck._();
  DeliveryAck createEmptyInstance() => create();
  static $pb.PbList<DeliveryAck> createRepeated() => $pb.PbList<DeliveryAck>();
  @$core.pragma('dart2js:noInline')
  static DeliveryAck getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeliveryAck>(create);
  static DeliveryAck? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get chatId => $_getSZ(0);
  @$pb.TagNumber(1)
  set chatId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasChatId() => $_has(0);
  @$pb.TagNumber(1)
  void clearChatId() => clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.String> get messageIds => $_getList(1);
}

class Presence extends $pb.GeneratedMessage {
  factory Presence({
    $core.String? userId,
    PresenceStatus? status,
    $fixnum.Int64? lastActiveAt,
    $core.String? clientType,
    $core.String? deviceId,
    $core.bool? isBroadcast,
    $core.String? message,
  }) {
    final $result = create();
    if (userId != null) {
      $result.userId = userId;
    }
    if (status != null) {
      $result.status = status;
    }
    if (lastActiveAt != null) {
      $result.lastActiveAt = lastActiveAt;
    }
    if (clientType != null) {
      $result.clientType = clientType;
    }
    if (deviceId != null) {
      $result.deviceId = deviceId;
    }
    if (isBroadcast != null) {
      $result.isBroadcast = isBroadcast;
    }
    if (message != null) {
      $result.message = message;
    }
    return $result;
  }
  Presence._() : super();
  factory Presence.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Presence.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Presence', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'userId')
    ..e<PresenceStatus>(2, _omitFieldNames ? '' : 'status', $pb.PbFieldType.OE, defaultOrMaker: PresenceStatus.ONLINE, valueOf: PresenceStatus.valueOf, enumValues: PresenceStatus.values)
    ..aInt64(3, _omitFieldNames ? '' : 'lastActiveAt')
    ..aOS(4, _omitFieldNames ? '' : 'clientType')
    ..aOS(5, _omitFieldNames ? '' : 'deviceId')
    ..aOB(6, _omitFieldNames ? '' : 'isBroadcast')
    ..aOS(7, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Presence clone() => Presence()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Presence copyWith(void Function(Presence) updates) => super.copyWith((message) => updates(message as Presence)) as Presence;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Presence create() => Presence._();
  Presence createEmptyInstance() => create();
  static $pb.PbList<Presence> createRepeated() => $pb.PbList<Presence>();
  @$core.pragma('dart2js:noInline')
  static Presence getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Presence>(create);
  static Presence? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => clearField(1);

  @$pb.TagNumber(2)
  PresenceStatus get status => $_getN(1);
  @$pb.TagNumber(2)
  set status(PresenceStatus v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get lastActiveAt => $_getI64(2);
  @$pb.TagNumber(3)
  set lastActiveAt($fixnum.Int64 v) { $_setInt64(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasLastActiveAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearLastActiveAt() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get clientType => $_getSZ(3);
  @$pb.TagNumber(4)
  set clientType($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasClientType() => $_has(3);
  @$pb.TagNumber(4)
  void clearClientType() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get deviceId => $_getSZ(4);
  @$pb.TagNumber(5)
  set deviceId($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasDeviceId() => $_has(4);
  @$pb.TagNumber(5)
  void clearDeviceId() => clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isBroadcast => $_getBF(5);
  @$pb.TagNumber(6)
  set isBroadcast($core.bool v) { $_setBool(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasIsBroadcast() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsBroadcast() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get message => $_getSZ(6);
  @$pb.TagNumber(7)
  set message($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasMessage() => $_has(6);
  @$pb.TagNumber(7)
  void clearMessage() => clearField(7);
}

class FriendRequestEvent extends $pb.GeneratedMessage {
  factory FriendRequestEvent({
    $core.String? requestId,
    $core.String? requesterId,
    $core.String? receiverId,
    FriendRequestStatus? status,
    $core.String? requestMsg,
    $fixnum.Int64? createdAt,
    $fixnum.Int64? handledAt,
    $core.String? handlerId,
    FriendRequestEventType? eventType,
    $core.bool? unread,
  }) {
    final $result = create();
    if (requestId != null) {
      $result.requestId = requestId;
    }
    if (requesterId != null) {
      $result.requesterId = requesterId;
    }
    if (receiverId != null) {
      $result.receiverId = receiverId;
    }
    if (status != null) {
      $result.status = status;
    }
    if (requestMsg != null) {
      $result.requestMsg = requestMsg;
    }
    if (createdAt != null) {
      $result.createdAt = createdAt;
    }
    if (handledAt != null) {
      $result.handledAt = handledAt;
    }
    if (handlerId != null) {
      $result.handlerId = handlerId;
    }
    if (eventType != null) {
      $result.eventType = eventType;
    }
    if (unread != null) {
      $result.unread = unread;
    }
    return $result;
  }
  FriendRequestEvent._() : super();
  factory FriendRequestEvent.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory FriendRequestEvent.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'FriendRequestEvent', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'requestId')
    ..aOS(2, _omitFieldNames ? '' : 'requesterId')
    ..aOS(3, _omitFieldNames ? '' : 'receiverId')
    ..e<FriendRequestStatus>(4, _omitFieldNames ? '' : 'status', $pb.PbFieldType.OE, defaultOrMaker: FriendRequestStatus.FRIEND_REQUEST_PENDING, valueOf: FriendRequestStatus.valueOf, enumValues: FriendRequestStatus.values)
    ..aOS(5, _omitFieldNames ? '' : 'requestMsg')
    ..aInt64(6, _omitFieldNames ? '' : 'createdAt')
    ..aInt64(7, _omitFieldNames ? '' : 'handledAt')
    ..aOS(8, _omitFieldNames ? '' : 'handlerId')
    ..e<FriendRequestEventType>(9, _omitFieldNames ? '' : 'eventType', $pb.PbFieldType.OE, defaultOrMaker: FriendRequestEventType.FRIEND_REQUEST_CREATED, valueOf: FriendRequestEventType.valueOf, enumValues: FriendRequestEventType.values)
    ..aOB(10, _omitFieldNames ? '' : 'unread')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  FriendRequestEvent clone() => FriendRequestEvent()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  FriendRequestEvent copyWith(void Function(FriendRequestEvent) updates) => super.copyWith((message) => updates(message as FriendRequestEvent)) as FriendRequestEvent;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static FriendRequestEvent create() => FriendRequestEvent._();
  FriendRequestEvent createEmptyInstance() => create();
  static $pb.PbList<FriendRequestEvent> createRepeated() => $pb.PbList<FriendRequestEvent>();
  @$core.pragma('dart2js:noInline')
  static FriendRequestEvent getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FriendRequestEvent>(create);
  static FriendRequestEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get requestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set requestId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasRequestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get requesterId => $_getSZ(1);
  @$pb.TagNumber(2)
  set requesterId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasRequesterId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRequesterId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get receiverId => $_getSZ(2);
  @$pb.TagNumber(3)
  set receiverId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasReceiverId() => $_has(2);
  @$pb.TagNumber(3)
  void clearReceiverId() => clearField(3);

  @$pb.TagNumber(4)
  FriendRequestStatus get status => $_getN(3);
  @$pb.TagNumber(4)
  set status(FriendRequestStatus v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearStatus() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get requestMsg => $_getSZ(4);
  @$pb.TagNumber(5)
  set requestMsg($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasRequestMsg() => $_has(4);
  @$pb.TagNumber(5)
  void clearRequestMsg() => clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get createdAt => $_getI64(5);
  @$pb.TagNumber(6)
  set createdAt($fixnum.Int64 v) { $_setInt64(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasCreatedAt() => $_has(5);
  @$pb.TagNumber(6)
  void clearCreatedAt() => clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get handledAt => $_getI64(6);
  @$pb.TagNumber(7)
  set handledAt($fixnum.Int64 v) { $_setInt64(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasHandledAt() => $_has(6);
  @$pb.TagNumber(7)
  void clearHandledAt() => clearField(7);

  @$pb.TagNumber(8)
  $core.String get handlerId => $_getSZ(7);
  @$pb.TagNumber(8)
  set handlerId($core.String v) { $_setString(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasHandlerId() => $_has(7);
  @$pb.TagNumber(8)
  void clearHandlerId() => clearField(8);

  @$pb.TagNumber(9)
  FriendRequestEventType get eventType => $_getN(8);
  @$pb.TagNumber(9)
  set eventType(FriendRequestEventType v) { setField(9, v); }
  @$pb.TagNumber(9)
  $core.bool hasEventType() => $_has(8);
  @$pb.TagNumber(9)
  void clearEventType() => clearField(9);

  @$pb.TagNumber(10)
  $core.bool get unread => $_getBF(9);
  @$pb.TagNumber(10)
  set unread($core.bool v) { $_setBool(9, v); }
  @$pb.TagNumber(10)
  $core.bool hasUnread() => $_has(9);
  @$pb.TagNumber(10)
  void clearUnread() => clearField(10);
}

/// 仅用于群聊文本，start/length 是以 UTF-16 代码单元计的区间；不包含尾部空格。
class MentionSpan extends $pb.GeneratedMessage {
  factory MentionSpan({
    $core.int? start,
    $core.int? length,
    $core.String? userId,
    $core.bool? all,
  }) {
    final $result = create();
    if (start != null) {
      $result.start = start;
    }
    if (length != null) {
      $result.length = length;
    }
    if (userId != null) {
      $result.userId = userId;
    }
    if (all != null) {
      $result.all = all;
    }
    return $result;
  }
  MentionSpan._() : super();
  factory MentionSpan.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory MentionSpan.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MentionSpan', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'start', $pb.PbFieldType.O3)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'length', $pb.PbFieldType.O3)
    ..aOS(3, _omitFieldNames ? '' : 'userId')
    ..aOB(4, _omitFieldNames ? '' : 'all')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  MentionSpan clone() => MentionSpan()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  MentionSpan copyWith(void Function(MentionSpan) updates) => super.copyWith((message) => updates(message as MentionSpan)) as MentionSpan;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MentionSpan create() => MentionSpan._();
  MentionSpan createEmptyInstance() => create();
  static $pb.PbList<MentionSpan> createRepeated() => $pb.PbList<MentionSpan>();
  @$core.pragma('dart2js:noInline')
  static MentionSpan getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MentionSpan>(create);
  static MentionSpan? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get start => $_getIZ(0);
  @$pb.TagNumber(1)
  set start($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasStart() => $_has(0);
  @$pb.TagNumber(1)
  void clearStart() => clearField(1);

  @$pb.TagNumber(2)
  $core.int get length => $_getIZ(1);
  @$pb.TagNumber(2)
  set length($core.int v) { $_setSignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasLength() => $_has(1);
  @$pb.TagNumber(2)
  void clearLength() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get userId => $_getSZ(2);
  @$pb.TagNumber(3)
  set userId($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasUserId() => $_has(2);
  @$pb.TagNumber(3)
  void clearUserId() => clearField(3);

  @$pb.TagNumber(4)
  $core.bool get all => $_getBF(3);
  @$pb.TagNumber(4)
  set all($core.bool v) { $_setBool(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasAll() => $_has(3);
  @$pb.TagNumber(4)
  void clearAll() => clearField(4);
}

enum MsgBody_Content {
  textContent, 
  imageContent, 
  textAndImageContent, 
  pongPing, 
  pongResponse, 
  authMessage, 
  presenceMessage, 
  friendRequestEvent, 
  fileContent, 
  videoContent, 
  audioContent, 
  recallContent, 
  deliveryAck, 
  notSet
}

class MsgBody extends $pb.GeneratedMessage {
  factory MsgBody({
    $core.String? messageId,
    MessageType? messageType,
    User? sender,
    $fixnum.Int64? timestamp,
    $core.bool? isGroup,
    SingleChatInfo? singleChatInfo,
    GroupChatInfo? groupChatInfo,
    TextContent? textContent,
    ImageContent? imageContent,
    TextAndImageContent? textAndImageContent,
    Ping? pongPing,
    Pong? pongResponse,
    Auth? authMessage,
    Presence? presenceMessage,
    FriendRequestEvent? friendRequestEvent,
    FileContent? fileContent,
    VideoContent? videoContent,
    AudioContent? audioContent,
    RecallContent? recallContent,
    $core.String? clientMessageId,
    $core.String? replyMessageId,
    $core.String? forwardMessageId,
    $core.Iterable<$core.String>? mentionUserIds,
    $core.bool? mentionAll,
    $core.Iterable<MentionSpan>? mentionSpans,
    DeliveryAck? deliveryAck,
  }) {
    final $result = create();
    if (messageId != null) {
      $result.messageId = messageId;
    }
    if (messageType != null) {
      $result.messageType = messageType;
    }
    if (sender != null) {
      $result.sender = sender;
    }
    if (timestamp != null) {
      $result.timestamp = timestamp;
    }
    if (isGroup != null) {
      $result.isGroup = isGroup;
    }
    if (singleChatInfo != null) {
      $result.singleChatInfo = singleChatInfo;
    }
    if (groupChatInfo != null) {
      $result.groupChatInfo = groupChatInfo;
    }
    if (textContent != null) {
      $result.textContent = textContent;
    }
    if (imageContent != null) {
      $result.imageContent = imageContent;
    }
    if (textAndImageContent != null) {
      $result.textAndImageContent = textAndImageContent;
    }
    if (pongPing != null) {
      $result.pongPing = pongPing;
    }
    if (pongResponse != null) {
      $result.pongResponse = pongResponse;
    }
    if (authMessage != null) {
      $result.authMessage = authMessage;
    }
    if (presenceMessage != null) {
      $result.presenceMessage = presenceMessage;
    }
    if (friendRequestEvent != null) {
      $result.friendRequestEvent = friendRequestEvent;
    }
    if (fileContent != null) {
      $result.fileContent = fileContent;
    }
    if (videoContent != null) {
      $result.videoContent = videoContent;
    }
    if (audioContent != null) {
      $result.audioContent = audioContent;
    }
    if (recallContent != null) {
      $result.recallContent = recallContent;
    }
    if (clientMessageId != null) {
      $result.clientMessageId = clientMessageId;
    }
    if (replyMessageId != null) {
      $result.replyMessageId = replyMessageId;
    }
    if (forwardMessageId != null) {
      $result.forwardMessageId = forwardMessageId;
    }
    if (mentionUserIds != null) {
      $result.mentionUserIds.addAll(mentionUserIds);
    }
    if (mentionAll != null) {
      $result.mentionAll = mentionAll;
    }
    if (mentionSpans != null) {
      $result.mentionSpans.addAll(mentionSpans);
    }
    if (deliveryAck != null) {
      $result.deliveryAck = deliveryAck;
    }
    return $result;
  }
  MsgBody._() : super();
  factory MsgBody.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory MsgBody.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static const $core.Map<$core.int, MsgBody_Content> _MsgBody_ContentByTag = {
    8 : MsgBody_Content.textContent,
    9 : MsgBody_Content.imageContent,
    10 : MsgBody_Content.textAndImageContent,
    11 : MsgBody_Content.pongPing,
    12 : MsgBody_Content.pongResponse,
    13 : MsgBody_Content.authMessage,
    14 : MsgBody_Content.presenceMessage,
    15 : MsgBody_Content.friendRequestEvent,
    16 : MsgBody_Content.fileContent,
    17 : MsgBody_Content.videoContent,
    18 : MsgBody_Content.audioContent,
    19 : MsgBody_Content.recallContent,
    26 : MsgBody_Content.deliveryAck,
    0 : MsgBody_Content.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'MsgBody', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..oo(0, [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 26])
    ..aOS(1, _omitFieldNames ? '' : 'messageId')
    ..e<MessageType>(2, _omitFieldNames ? '' : 'messageType', $pb.PbFieldType.OE, defaultOrMaker: MessageType.TEXT, valueOf: MessageType.valueOf, enumValues: MessageType.values)
    ..aOM<User>(3, _omitFieldNames ? '' : 'sender', subBuilder: User.create)
    ..aInt64(4, _omitFieldNames ? '' : 'timestamp')
    ..aOB(5, _omitFieldNames ? '' : 'isGroup')
    ..aOM<SingleChatInfo>(6, _omitFieldNames ? '' : 'singleChatInfo', subBuilder: SingleChatInfo.create)
    ..aOM<GroupChatInfo>(7, _omitFieldNames ? '' : 'groupChatInfo', subBuilder: GroupChatInfo.create)
    ..aOM<TextContent>(8, _omitFieldNames ? '' : 'textContent', subBuilder: TextContent.create)
    ..aOM<ImageContent>(9, _omitFieldNames ? '' : 'imageContent', subBuilder: ImageContent.create)
    ..aOM<TextAndImageContent>(10, _omitFieldNames ? '' : 'textAndImageContent', subBuilder: TextAndImageContent.create)
    ..aOM<Ping>(11, _omitFieldNames ? '' : 'pongPing', subBuilder: Ping.create)
    ..aOM<Pong>(12, _omitFieldNames ? '' : 'pongResponse', subBuilder: Pong.create)
    ..aOM<Auth>(13, _omitFieldNames ? '' : 'authMessage', subBuilder: Auth.create)
    ..aOM<Presence>(14, _omitFieldNames ? '' : 'presenceMessage', subBuilder: Presence.create)
    ..aOM<FriendRequestEvent>(15, _omitFieldNames ? '' : 'friendRequestEvent', subBuilder: FriendRequestEvent.create)
    ..aOM<FileContent>(16, _omitFieldNames ? '' : 'fileContent', subBuilder: FileContent.create)
    ..aOM<VideoContent>(17, _omitFieldNames ? '' : 'videoContent', subBuilder: VideoContent.create)
    ..aOM<AudioContent>(18, _omitFieldNames ? '' : 'audioContent', subBuilder: AudioContent.create)
    ..aOM<RecallContent>(19, _omitFieldNames ? '' : 'recallContent', subBuilder: RecallContent.create)
    ..aOS(20, _omitFieldNames ? '' : 'clientMessageId')
    ..aOS(21, _omitFieldNames ? '' : 'replyMessageId')
    ..aOS(22, _omitFieldNames ? '' : 'forwardMessageId')
    ..pPS(23, _omitFieldNames ? '' : 'mentionUserIds')
    ..aOB(24, _omitFieldNames ? '' : 'mentionAll')
    ..pc<MentionSpan>(25, _omitFieldNames ? '' : 'mentionSpans', $pb.PbFieldType.PM, subBuilder: MentionSpan.create)
    ..aOM<DeliveryAck>(26, _omitFieldNames ? '' : 'deliveryAck', subBuilder: DeliveryAck.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  MsgBody clone() => MsgBody()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  MsgBody copyWith(void Function(MsgBody) updates) => super.copyWith((message) => updates(message as MsgBody)) as MsgBody;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MsgBody create() => MsgBody._();
  MsgBody createEmptyInstance() => create();
  static $pb.PbList<MsgBody> createRepeated() => $pb.PbList<MsgBody>();
  @$core.pragma('dart2js:noInline')
  static MsgBody getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MsgBody>(create);
  static MsgBody? _defaultInstance;

  MsgBody_Content whichContent() => _MsgBody_ContentByTag[$_whichOneof(0)]!;
  void clearContent() => clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get messageId => $_getSZ(0);
  @$pb.TagNumber(1)
  set messageId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasMessageId() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessageId() => clearField(1);

  @$pb.TagNumber(2)
  MessageType get messageType => $_getN(1);
  @$pb.TagNumber(2)
  set messageType(MessageType v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasMessageType() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessageType() => clearField(2);

  @$pb.TagNumber(3)
  User get sender => $_getN(2);
  @$pb.TagNumber(3)
  set sender(User v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasSender() => $_has(2);
  @$pb.TagNumber(3)
  void clearSender() => clearField(3);
  @$pb.TagNumber(3)
  User ensureSender() => $_ensure(2);

  @$pb.TagNumber(4)
  $fixnum.Int64 get timestamp => $_getI64(3);
  @$pb.TagNumber(4)
  set timestamp($fixnum.Int64 v) { $_setInt64(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasTimestamp() => $_has(3);
  @$pb.TagNumber(4)
  void clearTimestamp() => clearField(4);

  @$pb.TagNumber(5)
  $core.bool get isGroup => $_getBF(4);
  @$pb.TagNumber(5)
  set isGroup($core.bool v) { $_setBool(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasIsGroup() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsGroup() => clearField(5);

  @$pb.TagNumber(6)
  SingleChatInfo get singleChatInfo => $_getN(5);
  @$pb.TagNumber(6)
  set singleChatInfo(SingleChatInfo v) { setField(6, v); }
  @$pb.TagNumber(6)
  $core.bool hasSingleChatInfo() => $_has(5);
  @$pb.TagNumber(6)
  void clearSingleChatInfo() => clearField(6);
  @$pb.TagNumber(6)
  SingleChatInfo ensureSingleChatInfo() => $_ensure(5);

  @$pb.TagNumber(7)
  GroupChatInfo get groupChatInfo => $_getN(6);
  @$pb.TagNumber(7)
  set groupChatInfo(GroupChatInfo v) { setField(7, v); }
  @$pb.TagNumber(7)
  $core.bool hasGroupChatInfo() => $_has(6);
  @$pb.TagNumber(7)
  void clearGroupChatInfo() => clearField(7);
  @$pb.TagNumber(7)
  GroupChatInfo ensureGroupChatInfo() => $_ensure(6);

  @$pb.TagNumber(8)
  TextContent get textContent => $_getN(7);
  @$pb.TagNumber(8)
  set textContent(TextContent v) { setField(8, v); }
  @$pb.TagNumber(8)
  $core.bool hasTextContent() => $_has(7);
  @$pb.TagNumber(8)
  void clearTextContent() => clearField(8);
  @$pb.TagNumber(8)
  TextContent ensureTextContent() => $_ensure(7);

  @$pb.TagNumber(9)
  ImageContent get imageContent => $_getN(8);
  @$pb.TagNumber(9)
  set imageContent(ImageContent v) { setField(9, v); }
  @$pb.TagNumber(9)
  $core.bool hasImageContent() => $_has(8);
  @$pb.TagNumber(9)
  void clearImageContent() => clearField(9);
  @$pb.TagNumber(9)
  ImageContent ensureImageContent() => $_ensure(8);

  @$pb.TagNumber(10)
  TextAndImageContent get textAndImageContent => $_getN(9);
  @$pb.TagNumber(10)
  set textAndImageContent(TextAndImageContent v) { setField(10, v); }
  @$pb.TagNumber(10)
  $core.bool hasTextAndImageContent() => $_has(9);
  @$pb.TagNumber(10)
  void clearTextAndImageContent() => clearField(10);
  @$pb.TagNumber(10)
  TextAndImageContent ensureTextAndImageContent() => $_ensure(9);

  @$pb.TagNumber(11)
  Ping get pongPing => $_getN(10);
  @$pb.TagNumber(11)
  set pongPing(Ping v) { setField(11, v); }
  @$pb.TagNumber(11)
  $core.bool hasPongPing() => $_has(10);
  @$pb.TagNumber(11)
  void clearPongPing() => clearField(11);
  @$pb.TagNumber(11)
  Ping ensurePongPing() => $_ensure(10);

  @$pb.TagNumber(12)
  Pong get pongResponse => $_getN(11);
  @$pb.TagNumber(12)
  set pongResponse(Pong v) { setField(12, v); }
  @$pb.TagNumber(12)
  $core.bool hasPongResponse() => $_has(11);
  @$pb.TagNumber(12)
  void clearPongResponse() => clearField(12);
  @$pb.TagNumber(12)
  Pong ensurePongResponse() => $_ensure(11);

  @$pb.TagNumber(13)
  Auth get authMessage => $_getN(12);
  @$pb.TagNumber(13)
  set authMessage(Auth v) { setField(13, v); }
  @$pb.TagNumber(13)
  $core.bool hasAuthMessage() => $_has(12);
  @$pb.TagNumber(13)
  void clearAuthMessage() => clearField(13);
  @$pb.TagNumber(13)
  Auth ensureAuthMessage() => $_ensure(12);

  @$pb.TagNumber(14)
  Presence get presenceMessage => $_getN(13);
  @$pb.TagNumber(14)
  set presenceMessage(Presence v) { setField(14, v); }
  @$pb.TagNumber(14)
  $core.bool hasPresenceMessage() => $_has(13);
  @$pb.TagNumber(14)
  void clearPresenceMessage() => clearField(14);
  @$pb.TagNumber(14)
  Presence ensurePresenceMessage() => $_ensure(13);

  @$pb.TagNumber(15)
  FriendRequestEvent get friendRequestEvent => $_getN(14);
  @$pb.TagNumber(15)
  set friendRequestEvent(FriendRequestEvent v) { setField(15, v); }
  @$pb.TagNumber(15)
  $core.bool hasFriendRequestEvent() => $_has(14);
  @$pb.TagNumber(15)
  void clearFriendRequestEvent() => clearField(15);
  @$pb.TagNumber(15)
  FriendRequestEvent ensureFriendRequestEvent() => $_ensure(14);

  @$pb.TagNumber(16)
  FileContent get fileContent => $_getN(15);
  @$pb.TagNumber(16)
  set fileContent(FileContent v) { setField(16, v); }
  @$pb.TagNumber(16)
  $core.bool hasFileContent() => $_has(15);
  @$pb.TagNumber(16)
  void clearFileContent() => clearField(16);
  @$pb.TagNumber(16)
  FileContent ensureFileContent() => $_ensure(15);

  @$pb.TagNumber(17)
  VideoContent get videoContent => $_getN(16);
  @$pb.TagNumber(17)
  set videoContent(VideoContent v) { setField(17, v); }
  @$pb.TagNumber(17)
  $core.bool hasVideoContent() => $_has(16);
  @$pb.TagNumber(17)
  void clearVideoContent() => clearField(17);
  @$pb.TagNumber(17)
  VideoContent ensureVideoContent() => $_ensure(16);

  @$pb.TagNumber(18)
  AudioContent get audioContent => $_getN(17);
  @$pb.TagNumber(18)
  set audioContent(AudioContent v) { setField(18, v); }
  @$pb.TagNumber(18)
  $core.bool hasAudioContent() => $_has(17);
  @$pb.TagNumber(18)
  void clearAudioContent() => clearField(18);
  @$pb.TagNumber(18)
  AudioContent ensureAudioContent() => $_ensure(17);

  @$pb.TagNumber(19)
  RecallContent get recallContent => $_getN(18);
  @$pb.TagNumber(19)
  set recallContent(RecallContent v) { setField(19, v); }
  @$pb.TagNumber(19)
  $core.bool hasRecallContent() => $_has(18);
  @$pb.TagNumber(19)
  void clearRecallContent() => clearField(19);
  @$pb.TagNumber(19)
  RecallContent ensureRecallContent() => $_ensure(18);

  /// 客户端生成的单次发送标识；同一发送者不得将其用于不同请求。
  @$pb.TagNumber(20)
  $core.String get clientMessageId => $_getSZ(19);
  @$pb.TagNumber(20)
  set clientMessageId($core.String v) { $_setString(19, v); }
  @$pb.TagNumber(20)
  $core.bool hasClientMessageId() => $_has(19);
  @$pb.TagNumber(20)
  void clearClientMessageId() => clearField(20);

  /// 同会话内被引用的消息；转发来源可属于发送者可访问的其他会话。
  @$pb.TagNumber(21)
  $core.String get replyMessageId => $_getSZ(20);
  @$pb.TagNumber(21)
  set replyMessageId($core.String v) { $_setString(20, v); }
  @$pb.TagNumber(21)
  $core.bool hasReplyMessageId() => $_has(20);
  @$pb.TagNumber(21)
  void clearReplyMessageId() => clearField(21);

  @$pb.TagNumber(22)
  $core.String get forwardMessageId => $_getSZ(21);
  @$pb.TagNumber(22)
  set forwardMessageId($core.String v) { $_setString(21, v); }
  @$pb.TagNumber(22)
  $core.bool hasForwardMessageId() => $_has(21);
  @$pb.TagNumber(22)
  void clearForwardMessageId() => clearField(22);

  /// 群聊提及目标；服务端在 @所有人 时填入发送时的成员快照。
  @$pb.TagNumber(23)
  $core.List<$core.String> get mentionUserIds => $_getList(22);

  @$pb.TagNumber(24)
  $core.bool get mentionAll => $_getBF(23);
  @$pb.TagNumber(24)
  set mentionAll($core.bool v) { $_setBool(23, v); }
  @$pb.TagNumber(24)
  $core.bool hasMentionAll() => $_has(23);
  @$pb.TagNumber(24)
  void clearMentionAll() => clearField(24);

  @$pb.TagNumber(25)
  $core.List<MentionSpan> get mentionSpans => $_getList(24);

  @$pb.TagNumber(26)
  DeliveryAck get deliveryAck => $_getN(25);
  @$pb.TagNumber(26)
  set deliveryAck(DeliveryAck v) { setField(26, v); }
  @$pb.TagNumber(26)
  $core.bool hasDeliveryAck() => $_has(25);
  @$pb.TagNumber(26)
  void clearDeliveryAck() => clearField(26);
  @$pb.TagNumber(26)
  DeliveryAck ensureDeliveryAck() => $_ensure(25);
}

class GroupChatInfo extends $pb.GeneratedMessage {
  factory GroupChatInfo({
    $core.String? chatId,
    $core.String? groupId,
  }) {
    final $result = create();
    if (chatId != null) {
      $result.chatId = chatId;
    }
    if (groupId != null) {
      $result.groupId = groupId;
    }
    return $result;
  }
  GroupChatInfo._() : super();
  factory GroupChatInfo.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory GroupChatInfo.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'GroupChatInfo', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'chatId')
    ..aOS(2, _omitFieldNames ? '' : 'groupId')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  GroupChatInfo clone() => GroupChatInfo()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  GroupChatInfo copyWith(void Function(GroupChatInfo) updates) => super.copyWith((message) => updates(message as GroupChatInfo)) as GroupChatInfo;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GroupChatInfo create() => GroupChatInfo._();
  GroupChatInfo createEmptyInstance() => create();
  static $pb.PbList<GroupChatInfo> createRepeated() => $pb.PbList<GroupChatInfo>();
  @$core.pragma('dart2js:noInline')
  static GroupChatInfo getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GroupChatInfo>(create);
  static GroupChatInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get chatId => $_getSZ(0);
  @$pb.TagNumber(1)
  set chatId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasChatId() => $_has(0);
  @$pb.TagNumber(1)
  void clearChatId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get groupId => $_getSZ(1);
  @$pb.TagNumber(2)
  set groupId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasGroupId() => $_has(1);
  @$pb.TagNumber(2)
  void clearGroupId() => clearField(2);
}

class SingleChatInfo extends $pb.GeneratedMessage {
  factory SingleChatInfo({
    $core.String? chatId,
    $core.String? user1Id,
    $core.String? user2Id,
  }) {
    final $result = create();
    if (chatId != null) {
      $result.chatId = chatId;
    }
    if (user1Id != null) {
      $result.user1Id = user1Id;
    }
    if (user2Id != null) {
      $result.user2Id = user2Id;
    }
    return $result;
  }
  SingleChatInfo._() : super();
  factory SingleChatInfo.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SingleChatInfo.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SingleChatInfo', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'chatId')
    ..aOS(2, _omitFieldNames ? '' : 'user1Id')
    ..aOS(3, _omitFieldNames ? '' : 'user2Id')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SingleChatInfo clone() => SingleChatInfo()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SingleChatInfo copyWith(void Function(SingleChatInfo) updates) => super.copyWith((message) => updates(message as SingleChatInfo)) as SingleChatInfo;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SingleChatInfo create() => SingleChatInfo._();
  SingleChatInfo createEmptyInstance() => create();
  static $pb.PbList<SingleChatInfo> createRepeated() => $pb.PbList<SingleChatInfo>();
  @$core.pragma('dart2js:noInline')
  static SingleChatInfo getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SingleChatInfo>(create);
  static SingleChatInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get chatId => $_getSZ(0);
  @$pb.TagNumber(1)
  set chatId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasChatId() => $_has(0);
  @$pb.TagNumber(1)
  void clearChatId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get user1Id => $_getSZ(1);
  @$pb.TagNumber(2)
  set user1Id($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasUser1Id() => $_has(1);
  @$pb.TagNumber(2)
  void clearUser1Id() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get user2Id => $_getSZ(2);
  @$pb.TagNumber(3)
  set user2Id($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasUser2Id() => $_has(2);
  @$pb.TagNumber(3)
  void clearUser2Id() => clearField(3);
}

class Ping extends $pb.GeneratedMessage {
  factory Ping({
    $core.String? pingId,
    $core.String? message,
  }) {
    final $result = create();
    if (pingId != null) {
      $result.pingId = pingId;
    }
    if (message != null) {
      $result.message = message;
    }
    return $result;
  }
  Ping._() : super();
  factory Ping.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Ping.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Ping', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'pingId')
    ..aOS(2, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Ping clone() => Ping()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Ping copyWith(void Function(Ping) updates) => super.copyWith((message) => updates(message as Ping)) as Ping;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Ping create() => Ping._();
  Ping createEmptyInstance() => create();
  static $pb.PbList<Ping> createRepeated() => $pb.PbList<Ping>();
  @$core.pragma('dart2js:noInline')
  static Ping getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Ping>(create);
  static Ping? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pingId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pingId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasPingId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPingId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get message => $_getSZ(1);
  @$pb.TagNumber(2)
  set message($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasMessage() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessage() => clearField(2);
}

class Pong extends $pb.GeneratedMessage {
  factory Pong({
    $core.String? pingId,
    $core.String? message,
  }) {
    final $result = create();
    if (pingId != null) {
      $result.pingId = pingId;
    }
    if (message != null) {
      $result.message = message;
    }
    return $result;
  }
  Pong._() : super();
  factory Pong.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Pong.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Pong', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'pingId')
    ..aOS(2, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Pong clone() => Pong()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Pong copyWith(void Function(Pong) updates) => super.copyWith((message) => updates(message as Pong)) as Pong;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Pong create() => Pong._();
  Pong createEmptyInstance() => create();
  static $pb.PbList<Pong> createRepeated() => $pb.PbList<Pong>();
  @$core.pragma('dart2js:noInline')
  static Pong getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Pong>(create);
  static Pong? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pingId => $_getSZ(0);
  @$pb.TagNumber(1)
  set pingId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasPingId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPingId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get message => $_getSZ(1);
  @$pb.TagNumber(2)
  set message($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasMessage() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessage() => clearField(2);
}

class Auth extends $pb.GeneratedMessage {
  factory Auth({
    $core.String? userId,
    $core.String? token,
    $core.bool? success,
    $core.String? message,
    $core.bool? deliveryAckSupported,
  }) {
    final $result = create();
    if (userId != null) {
      $result.userId = userId;
    }
    if (token != null) {
      $result.token = token;
    }
    if (success != null) {
      $result.success = success;
    }
    if (message != null) {
      $result.message = message;
    }
    if (deliveryAckSupported != null) {
      $result.deliveryAckSupported = deliveryAckSupported;
    }
    return $result;
  }
  Auth._() : super();
  factory Auth.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Auth.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Auth', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'userId')
    ..aOS(2, _omitFieldNames ? '' : 'token')
    ..aOB(3, _omitFieldNames ? '' : 'success')
    ..aOS(4, _omitFieldNames ? '' : 'message')
    ..aOB(5, _omitFieldNames ? '' : 'deliveryAckSupported')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Auth clone() => Auth()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Auth copyWith(void Function(Auth) updates) => super.copyWith((message) => updates(message as Auth)) as Auth;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Auth create() => Auth._();
  Auth createEmptyInstance() => create();
  static $pb.PbList<Auth> createRepeated() => $pb.PbList<Auth>();
  @$core.pragma('dart2js:noInline')
  static Auth getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Auth>(create);
  static Auth? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userId => $_getSZ(0);
  @$pb.TagNumber(1)
  set userId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUserId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get token => $_getSZ(1);
  @$pb.TagNumber(2)
  set token($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearToken() => clearField(2);

  @$pb.TagNumber(3)
  $core.bool get success => $_getBF(2);
  @$pb.TagNumber(3)
  set success($core.bool v) { $_setBool(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasSuccess() => $_has(2);
  @$pb.TagNumber(3)
  void clearSuccess() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get message => $_getSZ(3);
  @$pb.TagNumber(4)
  set message($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasMessage() => $_has(3);
  @$pb.TagNumber(4)
  void clearMessage() => clearField(4);

  @$pb.TagNumber(5)
  $core.bool get deliveryAckSupported => $_getBF(4);
  @$pb.TagNumber(5)
  set deliveryAckSupported($core.bool v) { $_setBool(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasDeliveryAckSupported() => $_has(4);
  @$pb.TagNumber(5)
  void clearDeliveryAckSupported() => clearField(5);
}

class ReadStatus extends $pb.GeneratedMessage {
  factory ReadStatus({
    $core.String? messageId,
    $core.String? userId,
    $core.String? readAt,
  }) {
    final $result = create();
    if (messageId != null) {
      $result.messageId = messageId;
    }
    if (userId != null) {
      $result.userId = userId;
    }
    if (readAt != null) {
      $result.readAt = readAt;
    }
    return $result;
  }
  ReadStatus._() : super();
  factory ReadStatus.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ReadStatus.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ReadStatus', package: const $pb.PackageName(_omitMessageNames ? '' : 'io.github.xiaotang.novartc.server.proto'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'messageId')
    ..aOS(2, _omitFieldNames ? '' : 'userId')
    ..aOS(3, _omitFieldNames ? '' : 'readAt')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ReadStatus clone() => ReadStatus()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ReadStatus copyWith(void Function(ReadStatus) updates) => super.copyWith((message) => updates(message as ReadStatus)) as ReadStatus;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ReadStatus create() => ReadStatus._();
  ReadStatus createEmptyInstance() => create();
  static $pb.PbList<ReadStatus> createRepeated() => $pb.PbList<ReadStatus>();
  @$core.pragma('dart2js:noInline')
  static ReadStatus getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ReadStatus>(create);
  static ReadStatus? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get messageId => $_getSZ(0);
  @$pb.TagNumber(1)
  set messageId($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasMessageId() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessageId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get userId => $_getSZ(1);
  @$pb.TagNumber(2)
  set userId($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get readAt => $_getSZ(2);
  @$pb.TagNumber(3)
  set readAt($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasReadAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearReadAt() => clearField(3);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
