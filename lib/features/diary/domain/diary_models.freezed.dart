// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diary_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageResponse {

 int get id; String get role; String get content; String? get imageUrl; DateTime get createdAt;
/// Create a copy of MessageResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageResponseCopyWith<MessageResponse> get copyWith => _$MessageResponseCopyWithImpl<MessageResponse>(this as MessageResponse, _$identity);

  /// Serializes this MessageResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.role, role) || other.role == role)&&(identical(other.content, content) || other.content == content)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,role,content,imageUrl,createdAt);

@override
String toString() {
  return 'MessageResponse(id: $id, role: $role, content: $content, imageUrl: $imageUrl, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $MessageResponseCopyWith<$Res>  {
  factory $MessageResponseCopyWith(MessageResponse value, $Res Function(MessageResponse) _then) = _$MessageResponseCopyWithImpl;
@useResult
$Res call({
 int id, String role, String content, String? imageUrl, DateTime createdAt
});




}
/// @nodoc
class _$MessageResponseCopyWithImpl<$Res>
    implements $MessageResponseCopyWith<$Res> {
  _$MessageResponseCopyWithImpl(this._self, this._then);

  final MessageResponse _self;
  final $Res Function(MessageResponse) _then;

/// Create a copy of MessageResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? role = null,Object? content = null,Object? imageUrl = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [MessageResponse].
extension MessageResponsePatterns on MessageResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessageResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessageResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessageResponse value)  $default,){
final _that = this;
switch (_that) {
case _MessageResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessageResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MessageResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String role,  String content,  String? imageUrl,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageResponse() when $default != null:
return $default(_that.id,_that.role,_that.content,_that.imageUrl,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String role,  String content,  String? imageUrl,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _MessageResponse():
return $default(_that.id,_that.role,_that.content,_that.imageUrl,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String role,  String content,  String? imageUrl,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _MessageResponse() when $default != null:
return $default(_that.id,_that.role,_that.content,_that.imageUrl,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessageResponse implements MessageResponse {
  const _MessageResponse({required this.id, required this.role, required this.content, this.imageUrl, required this.createdAt});
  factory _MessageResponse.fromJson(Map<String, dynamic> json) => _$MessageResponseFromJson(json);

@override final  int id;
@override final  String role;
@override final  String content;
@override final  String? imageUrl;
@override final  DateTime createdAt;

/// Create a copy of MessageResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageResponseCopyWith<_MessageResponse> get copyWith => __$MessageResponseCopyWithImpl<_MessageResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessageResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.role, role) || other.role == role)&&(identical(other.content, content) || other.content == content)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,role,content,imageUrl,createdAt);

@override
String toString() {
  return 'MessageResponse(id: $id, role: $role, content: $content, imageUrl: $imageUrl, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$MessageResponseCopyWith<$Res> implements $MessageResponseCopyWith<$Res> {
  factory _$MessageResponseCopyWith(_MessageResponse value, $Res Function(_MessageResponse) _then) = __$MessageResponseCopyWithImpl;
@override @useResult
$Res call({
 int id, String role, String content, String? imageUrl, DateTime createdAt
});




}
/// @nodoc
class __$MessageResponseCopyWithImpl<$Res>
    implements _$MessageResponseCopyWith<$Res> {
  __$MessageResponseCopyWithImpl(this._self, this._then);

  final _MessageResponse _self;
  final $Res Function(_MessageResponse) _then;

/// Create a copy of MessageResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? role = null,Object? content = null,Object? imageUrl = freezed,Object? createdAt = null,}) {
  return _then(_MessageResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$ConversationResponse {

 int get id; int get userId; DateTime get entryDate; DateTime get startedAt; DateTime? get endedAt; String get status; List<MessageResponse> get messages;
/// Create a copy of ConversationResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversationResponseCopyWith<ConversationResponse> get copyWith => _$ConversationResponseCopyWithImpl<ConversationResponse>(this as ConversationResponse, _$identity);

  /// Serializes this ConversationResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversationResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.entryDate, entryDate) || other.entryDate == entryDate)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.messages, messages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,entryDate,startedAt,endedAt,status,const DeepCollectionEquality().hash(messages));

@override
String toString() {
  return 'ConversationResponse(id: $id, userId: $userId, entryDate: $entryDate, startedAt: $startedAt, endedAt: $endedAt, status: $status, messages: $messages)';
}


}

/// @nodoc
abstract mixin class $ConversationResponseCopyWith<$Res>  {
  factory $ConversationResponseCopyWith(ConversationResponse value, $Res Function(ConversationResponse) _then) = _$ConversationResponseCopyWithImpl;
@useResult
$Res call({
 int id, int userId, DateTime entryDate, DateTime startedAt, DateTime? endedAt, String status, List<MessageResponse> messages
});




}
/// @nodoc
class _$ConversationResponseCopyWithImpl<$Res>
    implements $ConversationResponseCopyWith<$Res> {
  _$ConversationResponseCopyWithImpl(this._self, this._then);

  final ConversationResponse _self;
  final $Res Function(ConversationResponse) _then;

/// Create a copy of ConversationResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? entryDate = null,Object? startedAt = null,Object? endedAt = freezed,Object? status = null,Object? messages = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,entryDate: null == entryDate ? _self.entryDate : entryDate // ignore: cast_nullable_to_non_nullable
as DateTime,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<MessageResponse>,
  ));
}

}


/// Adds pattern-matching-related methods to [ConversationResponse].
extension ConversationResponsePatterns on ConversationResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConversationResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConversationResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConversationResponse value)  $default,){
final _that = this;
switch (_that) {
case _ConversationResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConversationResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ConversationResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int userId,  DateTime entryDate,  DateTime startedAt,  DateTime? endedAt,  String status,  List<MessageResponse> messages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConversationResponse() when $default != null:
return $default(_that.id,_that.userId,_that.entryDate,_that.startedAt,_that.endedAt,_that.status,_that.messages);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int userId,  DateTime entryDate,  DateTime startedAt,  DateTime? endedAt,  String status,  List<MessageResponse> messages)  $default,) {final _that = this;
switch (_that) {
case _ConversationResponse():
return $default(_that.id,_that.userId,_that.entryDate,_that.startedAt,_that.endedAt,_that.status,_that.messages);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int userId,  DateTime entryDate,  DateTime startedAt,  DateTime? endedAt,  String status,  List<MessageResponse> messages)?  $default,) {final _that = this;
switch (_that) {
case _ConversationResponse() when $default != null:
return $default(_that.id,_that.userId,_that.entryDate,_that.startedAt,_that.endedAt,_that.status,_that.messages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConversationResponse implements ConversationResponse {
  const _ConversationResponse({required this.id, required this.userId, required this.entryDate, required this.startedAt, this.endedAt, required this.status, final  List<MessageResponse> messages = const []}): _messages = messages;
  factory _ConversationResponse.fromJson(Map<String, dynamic> json) => _$ConversationResponseFromJson(json);

@override final  int id;
@override final  int userId;
@override final  DateTime entryDate;
@override final  DateTime startedAt;
@override final  DateTime? endedAt;
@override final  String status;
 final  List<MessageResponse> _messages;
@override@JsonKey() List<MessageResponse> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}


/// Create a copy of ConversationResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversationResponseCopyWith<_ConversationResponse> get copyWith => __$ConversationResponseCopyWithImpl<_ConversationResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConversationResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConversationResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.entryDate, entryDate) || other.entryDate == entryDate)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._messages, _messages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,entryDate,startedAt,endedAt,status,const DeepCollectionEquality().hash(_messages));

@override
String toString() {
  return 'ConversationResponse(id: $id, userId: $userId, entryDate: $entryDate, startedAt: $startedAt, endedAt: $endedAt, status: $status, messages: $messages)';
}


}

/// @nodoc
abstract mixin class _$ConversationResponseCopyWith<$Res> implements $ConversationResponseCopyWith<$Res> {
  factory _$ConversationResponseCopyWith(_ConversationResponse value, $Res Function(_ConversationResponse) _then) = __$ConversationResponseCopyWithImpl;
@override @useResult
$Res call({
 int id, int userId, DateTime entryDate, DateTime startedAt, DateTime? endedAt, String status, List<MessageResponse> messages
});




}
/// @nodoc
class __$ConversationResponseCopyWithImpl<$Res>
    implements _$ConversationResponseCopyWith<$Res> {
  __$ConversationResponseCopyWithImpl(this._self, this._then);

  final _ConversationResponse _self;
  final $Res Function(_ConversationResponse) _then;

/// Create a copy of ConversationResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? entryDate = null,Object? startedAt = null,Object? endedAt = freezed,Object? status = null,Object? messages = null,}) {
  return _then(_ConversationResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,entryDate: null == entryDate ? _self.entryDate : entryDate // ignore: cast_nullable_to_non_nullable
as DateTime,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<MessageResponse>,
  ));
}


}


/// @nodoc
mixin _$ConversationQualityInfo {

 bool get isSufficient; String get qualityLevel;// "insufficient" | "minimal" | "good" | "excellent"
 int get userMessageCount; int get totalUserContentLength; double get avgUserMessageLength; String get feedbackMessage;
/// Create a copy of ConversationQualityInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversationQualityInfoCopyWith<ConversationQualityInfo> get copyWith => _$ConversationQualityInfoCopyWithImpl<ConversationQualityInfo>(this as ConversationQualityInfo, _$identity);

  /// Serializes this ConversationQualityInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversationQualityInfo&&(identical(other.isSufficient, isSufficient) || other.isSufficient == isSufficient)&&(identical(other.qualityLevel, qualityLevel) || other.qualityLevel == qualityLevel)&&(identical(other.userMessageCount, userMessageCount) || other.userMessageCount == userMessageCount)&&(identical(other.totalUserContentLength, totalUserContentLength) || other.totalUserContentLength == totalUserContentLength)&&(identical(other.avgUserMessageLength, avgUserMessageLength) || other.avgUserMessageLength == avgUserMessageLength)&&(identical(other.feedbackMessage, feedbackMessage) || other.feedbackMessage == feedbackMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isSufficient,qualityLevel,userMessageCount,totalUserContentLength,avgUserMessageLength,feedbackMessage);

@override
String toString() {
  return 'ConversationQualityInfo(isSufficient: $isSufficient, qualityLevel: $qualityLevel, userMessageCount: $userMessageCount, totalUserContentLength: $totalUserContentLength, avgUserMessageLength: $avgUserMessageLength, feedbackMessage: $feedbackMessage)';
}


}

/// @nodoc
abstract mixin class $ConversationQualityInfoCopyWith<$Res>  {
  factory $ConversationQualityInfoCopyWith(ConversationQualityInfo value, $Res Function(ConversationQualityInfo) _then) = _$ConversationQualityInfoCopyWithImpl;
@useResult
$Res call({
 bool isSufficient, String qualityLevel, int userMessageCount, int totalUserContentLength, double avgUserMessageLength, String feedbackMessage
});




}
/// @nodoc
class _$ConversationQualityInfoCopyWithImpl<$Res>
    implements $ConversationQualityInfoCopyWith<$Res> {
  _$ConversationQualityInfoCopyWithImpl(this._self, this._then);

  final ConversationQualityInfo _self;
  final $Res Function(ConversationQualityInfo) _then;

/// Create a copy of ConversationQualityInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isSufficient = null,Object? qualityLevel = null,Object? userMessageCount = null,Object? totalUserContentLength = null,Object? avgUserMessageLength = null,Object? feedbackMessage = null,}) {
  return _then(_self.copyWith(
isSufficient: null == isSufficient ? _self.isSufficient : isSufficient // ignore: cast_nullable_to_non_nullable
as bool,qualityLevel: null == qualityLevel ? _self.qualityLevel : qualityLevel // ignore: cast_nullable_to_non_nullable
as String,userMessageCount: null == userMessageCount ? _self.userMessageCount : userMessageCount // ignore: cast_nullable_to_non_nullable
as int,totalUserContentLength: null == totalUserContentLength ? _self.totalUserContentLength : totalUserContentLength // ignore: cast_nullable_to_non_nullable
as int,avgUserMessageLength: null == avgUserMessageLength ? _self.avgUserMessageLength : avgUserMessageLength // ignore: cast_nullable_to_non_nullable
as double,feedbackMessage: null == feedbackMessage ? _self.feedbackMessage : feedbackMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ConversationQualityInfo].
extension ConversationQualityInfoPatterns on ConversationQualityInfo {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConversationQualityInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConversationQualityInfo() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConversationQualityInfo value)  $default,){
final _that = this;
switch (_that) {
case _ConversationQualityInfo():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConversationQualityInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ConversationQualityInfo() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isSufficient,  String qualityLevel,  int userMessageCount,  int totalUserContentLength,  double avgUserMessageLength,  String feedbackMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConversationQualityInfo() when $default != null:
return $default(_that.isSufficient,_that.qualityLevel,_that.userMessageCount,_that.totalUserContentLength,_that.avgUserMessageLength,_that.feedbackMessage);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isSufficient,  String qualityLevel,  int userMessageCount,  int totalUserContentLength,  double avgUserMessageLength,  String feedbackMessage)  $default,) {final _that = this;
switch (_that) {
case _ConversationQualityInfo():
return $default(_that.isSufficient,_that.qualityLevel,_that.userMessageCount,_that.totalUserContentLength,_that.avgUserMessageLength,_that.feedbackMessage);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isSufficient,  String qualityLevel,  int userMessageCount,  int totalUserContentLength,  double avgUserMessageLength,  String feedbackMessage)?  $default,) {final _that = this;
switch (_that) {
case _ConversationQualityInfo() when $default != null:
return $default(_that.isSufficient,_that.qualityLevel,_that.userMessageCount,_that.totalUserContentLength,_that.avgUserMessageLength,_that.feedbackMessage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConversationQualityInfo implements ConversationQualityInfo {
  const _ConversationQualityInfo({required this.isSufficient, required this.qualityLevel, required this.userMessageCount, required this.totalUserContentLength, required this.avgUserMessageLength, required this.feedbackMessage});
  factory _ConversationQualityInfo.fromJson(Map<String, dynamic> json) => _$ConversationQualityInfoFromJson(json);

@override final  bool isSufficient;
@override final  String qualityLevel;
// "insufficient" | "minimal" | "good" | "excellent"
@override final  int userMessageCount;
@override final  int totalUserContentLength;
@override final  double avgUserMessageLength;
@override final  String feedbackMessage;

/// Create a copy of ConversationQualityInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversationQualityInfoCopyWith<_ConversationQualityInfo> get copyWith => __$ConversationQualityInfoCopyWithImpl<_ConversationQualityInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConversationQualityInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConversationQualityInfo&&(identical(other.isSufficient, isSufficient) || other.isSufficient == isSufficient)&&(identical(other.qualityLevel, qualityLevel) || other.qualityLevel == qualityLevel)&&(identical(other.userMessageCount, userMessageCount) || other.userMessageCount == userMessageCount)&&(identical(other.totalUserContentLength, totalUserContentLength) || other.totalUserContentLength == totalUserContentLength)&&(identical(other.avgUserMessageLength, avgUserMessageLength) || other.avgUserMessageLength == avgUserMessageLength)&&(identical(other.feedbackMessage, feedbackMessage) || other.feedbackMessage == feedbackMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isSufficient,qualityLevel,userMessageCount,totalUserContentLength,avgUserMessageLength,feedbackMessage);

@override
String toString() {
  return 'ConversationQualityInfo(isSufficient: $isSufficient, qualityLevel: $qualityLevel, userMessageCount: $userMessageCount, totalUserContentLength: $totalUserContentLength, avgUserMessageLength: $avgUserMessageLength, feedbackMessage: $feedbackMessage)';
}


}

/// @nodoc
abstract mixin class _$ConversationQualityInfoCopyWith<$Res> implements $ConversationQualityInfoCopyWith<$Res> {
  factory _$ConversationQualityInfoCopyWith(_ConversationQualityInfo value, $Res Function(_ConversationQualityInfo) _then) = __$ConversationQualityInfoCopyWithImpl;
@override @useResult
$Res call({
 bool isSufficient, String qualityLevel, int userMessageCount, int totalUserContentLength, double avgUserMessageLength, String feedbackMessage
});




}
/// @nodoc
class __$ConversationQualityInfoCopyWithImpl<$Res>
    implements _$ConversationQualityInfoCopyWith<$Res> {
  __$ConversationQualityInfoCopyWithImpl(this._self, this._then);

  final _ConversationQualityInfo _self;
  final $Res Function(_ConversationQualityInfo) _then;

/// Create a copy of ConversationQualityInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isSufficient = null,Object? qualityLevel = null,Object? userMessageCount = null,Object? totalUserContentLength = null,Object? avgUserMessageLength = null,Object? feedbackMessage = null,}) {
  return _then(_ConversationQualityInfo(
isSufficient: null == isSufficient ? _self.isSufficient : isSufficient // ignore: cast_nullable_to_non_nullable
as bool,qualityLevel: null == qualityLevel ? _self.qualityLevel : qualityLevel // ignore: cast_nullable_to_non_nullable
as String,userMessageCount: null == userMessageCount ? _self.userMessageCount : userMessageCount // ignore: cast_nullable_to_non_nullable
as int,totalUserContentLength: null == totalUserContentLength ? _self.totalUserContentLength : totalUserContentLength // ignore: cast_nullable_to_non_nullable
as int,avgUserMessageLength: null == avgUserMessageLength ? _self.avgUserMessageLength : avgUserMessageLength // ignore: cast_nullable_to_non_nullable
as double,feedbackMessage: null == feedbackMessage ? _self.feedbackMessage : feedbackMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AiMessageResponse {

 int get messageId; String get content; String? get imageUrl; DateTime get createdAt; ConversationQualityInfo? get qualityInfo;
/// Create a copy of AiMessageResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiMessageResponseCopyWith<AiMessageResponse> get copyWith => _$AiMessageResponseCopyWithImpl<AiMessageResponse>(this as AiMessageResponse, _$identity);

  /// Serializes this AiMessageResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiMessageResponse&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.content, content) || other.content == content)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.qualityInfo, qualityInfo) || other.qualityInfo == qualityInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,messageId,content,imageUrl,createdAt,qualityInfo);

@override
String toString() {
  return 'AiMessageResponse(messageId: $messageId, content: $content, imageUrl: $imageUrl, createdAt: $createdAt, qualityInfo: $qualityInfo)';
}


}

/// @nodoc
abstract mixin class $AiMessageResponseCopyWith<$Res>  {
  factory $AiMessageResponseCopyWith(AiMessageResponse value, $Res Function(AiMessageResponse) _then) = _$AiMessageResponseCopyWithImpl;
@useResult
$Res call({
 int messageId, String content, String? imageUrl, DateTime createdAt, ConversationQualityInfo? qualityInfo
});


$ConversationQualityInfoCopyWith<$Res>? get qualityInfo;

}
/// @nodoc
class _$AiMessageResponseCopyWithImpl<$Res>
    implements $AiMessageResponseCopyWith<$Res> {
  _$AiMessageResponseCopyWithImpl(this._self, this._then);

  final AiMessageResponse _self;
  final $Res Function(AiMessageResponse) _then;

/// Create a copy of AiMessageResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? messageId = null,Object? content = null,Object? imageUrl = freezed,Object? createdAt = null,Object? qualityInfo = freezed,}) {
  return _then(_self.copyWith(
messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,qualityInfo: freezed == qualityInfo ? _self.qualityInfo : qualityInfo // ignore: cast_nullable_to_non_nullable
as ConversationQualityInfo?,
  ));
}
/// Create a copy of AiMessageResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConversationQualityInfoCopyWith<$Res>? get qualityInfo {
    if (_self.qualityInfo == null) {
    return null;
  }

  return $ConversationQualityInfoCopyWith<$Res>(_self.qualityInfo!, (value) {
    return _then(_self.copyWith(qualityInfo: value));
  });
}
}


/// Adds pattern-matching-related methods to [AiMessageResponse].
extension AiMessageResponsePatterns on AiMessageResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiMessageResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiMessageResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiMessageResponse value)  $default,){
final _that = this;
switch (_that) {
case _AiMessageResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiMessageResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AiMessageResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int messageId,  String content,  String? imageUrl,  DateTime createdAt,  ConversationQualityInfo? qualityInfo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiMessageResponse() when $default != null:
return $default(_that.messageId,_that.content,_that.imageUrl,_that.createdAt,_that.qualityInfo);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int messageId,  String content,  String? imageUrl,  DateTime createdAt,  ConversationQualityInfo? qualityInfo)  $default,) {final _that = this;
switch (_that) {
case _AiMessageResponse():
return $default(_that.messageId,_that.content,_that.imageUrl,_that.createdAt,_that.qualityInfo);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int messageId,  String content,  String? imageUrl,  DateTime createdAt,  ConversationQualityInfo? qualityInfo)?  $default,) {final _that = this;
switch (_that) {
case _AiMessageResponse() when $default != null:
return $default(_that.messageId,_that.content,_that.imageUrl,_that.createdAt,_that.qualityInfo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiMessageResponse implements AiMessageResponse {
  const _AiMessageResponse({required this.messageId, required this.content, this.imageUrl, required this.createdAt, this.qualityInfo});
  factory _AiMessageResponse.fromJson(Map<String, dynamic> json) => _$AiMessageResponseFromJson(json);

@override final  int messageId;
@override final  String content;
@override final  String? imageUrl;
@override final  DateTime createdAt;
@override final  ConversationQualityInfo? qualityInfo;

/// Create a copy of AiMessageResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiMessageResponseCopyWith<_AiMessageResponse> get copyWith => __$AiMessageResponseCopyWithImpl<_AiMessageResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AiMessageResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiMessageResponse&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.content, content) || other.content == content)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.qualityInfo, qualityInfo) || other.qualityInfo == qualityInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,messageId,content,imageUrl,createdAt,qualityInfo);

@override
String toString() {
  return 'AiMessageResponse(messageId: $messageId, content: $content, imageUrl: $imageUrl, createdAt: $createdAt, qualityInfo: $qualityInfo)';
}


}

/// @nodoc
abstract mixin class _$AiMessageResponseCopyWith<$Res> implements $AiMessageResponseCopyWith<$Res> {
  factory _$AiMessageResponseCopyWith(_AiMessageResponse value, $Res Function(_AiMessageResponse) _then) = __$AiMessageResponseCopyWithImpl;
@override @useResult
$Res call({
 int messageId, String content, String? imageUrl, DateTime createdAt, ConversationQualityInfo? qualityInfo
});


@override $ConversationQualityInfoCopyWith<$Res>? get qualityInfo;

}
/// @nodoc
class __$AiMessageResponseCopyWithImpl<$Res>
    implements _$AiMessageResponseCopyWith<$Res> {
  __$AiMessageResponseCopyWithImpl(this._self, this._then);

  final _AiMessageResponse _self;
  final $Res Function(_AiMessageResponse) _then;

/// Create a copy of AiMessageResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? messageId = null,Object? content = null,Object? imageUrl = freezed,Object? createdAt = null,Object? qualityInfo = freezed,}) {
  return _then(_AiMessageResponse(
messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,qualityInfo: freezed == qualityInfo ? _self.qualityInfo : qualityInfo // ignore: cast_nullable_to_non_nullable
as ConversationQualityInfo?,
  ));
}

/// Create a copy of AiMessageResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConversationQualityInfoCopyWith<$Res>? get qualityInfo {
    if (_self.qualityInfo == null) {
    return null;
  }

  return $ConversationQualityInfoCopyWith<$Res>(_self.qualityInfo!, (value) {
    return _then(_self.copyWith(qualityInfo: value));
  });
}
}


/// @nodoc
mixin _$DiaryEntry {

 int get id; int get userId; String get title; String get content; DateTime get entryDate; String get lengthType;// "summary" | "normal" | "detailed"
 int? get conversationId; String? get mood;// "긍정적" | "부정적" | "중립" | "복합적"
 String? get summary; DateTime get createdAt;
/// Create a copy of DiaryEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiaryEntryCopyWith<DiaryEntry> get copyWith => _$DiaryEntryCopyWithImpl<DiaryEntry>(this as DiaryEntry, _$identity);

  /// Serializes this DiaryEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiaryEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.entryDate, entryDate) || other.entryDate == entryDate)&&(identical(other.lengthType, lengthType) || other.lengthType == lengthType)&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,title,content,entryDate,lengthType,conversationId,mood,summary,createdAt);

@override
String toString() {
  return 'DiaryEntry(id: $id, userId: $userId, title: $title, content: $content, entryDate: $entryDate, lengthType: $lengthType, conversationId: $conversationId, mood: $mood, summary: $summary, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $DiaryEntryCopyWith<$Res>  {
  factory $DiaryEntryCopyWith(DiaryEntry value, $Res Function(DiaryEntry) _then) = _$DiaryEntryCopyWithImpl;
@useResult
$Res call({
 int id, int userId, String title, String content, DateTime entryDate, String lengthType, int? conversationId, String? mood, String? summary, DateTime createdAt
});




}
/// @nodoc
class _$DiaryEntryCopyWithImpl<$Res>
    implements $DiaryEntryCopyWith<$Res> {
  _$DiaryEntryCopyWithImpl(this._self, this._then);

  final DiaryEntry _self;
  final $Res Function(DiaryEntry) _then;

/// Create a copy of DiaryEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? title = null,Object? content = null,Object? entryDate = null,Object? lengthType = null,Object? conversationId = freezed,Object? mood = freezed,Object? summary = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,entryDate: null == entryDate ? _self.entryDate : entryDate // ignore: cast_nullable_to_non_nullable
as DateTime,lengthType: null == lengthType ? _self.lengthType : lengthType // ignore: cast_nullable_to_non_nullable
as String,conversationId: freezed == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as int?,mood: freezed == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [DiaryEntry].
extension DiaryEntryPatterns on DiaryEntry {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiaryEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiaryEntry value)  $default,){
final _that = this;
switch (_that) {
case _DiaryEntry():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiaryEntry value)?  $default,){
final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int userId,  String title,  String content,  DateTime entryDate,  String lengthType,  int? conversationId,  String? mood,  String? summary,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
return $default(_that.id,_that.userId,_that.title,_that.content,_that.entryDate,_that.lengthType,_that.conversationId,_that.mood,_that.summary,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int userId,  String title,  String content,  DateTime entryDate,  String lengthType,  int? conversationId,  String? mood,  String? summary,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _DiaryEntry():
return $default(_that.id,_that.userId,_that.title,_that.content,_that.entryDate,_that.lengthType,_that.conversationId,_that.mood,_that.summary,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int userId,  String title,  String content,  DateTime entryDate,  String lengthType,  int? conversationId,  String? mood,  String? summary,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
return $default(_that.id,_that.userId,_that.title,_that.content,_that.entryDate,_that.lengthType,_that.conversationId,_that.mood,_that.summary,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DiaryEntry implements DiaryEntry {
  const _DiaryEntry({required this.id, required this.userId, required this.title, required this.content, required this.entryDate, required this.lengthType, this.conversationId, this.mood, this.summary, required this.createdAt});
  factory _DiaryEntry.fromJson(Map<String, dynamic> json) => _$DiaryEntryFromJson(json);

@override final  int id;
@override final  int userId;
@override final  String title;
@override final  String content;
@override final  DateTime entryDate;
@override final  String lengthType;
// "summary" | "normal" | "detailed"
@override final  int? conversationId;
@override final  String? mood;
// "긍정적" | "부정적" | "중립" | "복합적"
@override final  String? summary;
@override final  DateTime createdAt;

/// Create a copy of DiaryEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiaryEntryCopyWith<_DiaryEntry> get copyWith => __$DiaryEntryCopyWithImpl<_DiaryEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DiaryEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiaryEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.entryDate, entryDate) || other.entryDate == entryDate)&&(identical(other.lengthType, lengthType) || other.lengthType == lengthType)&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,title,content,entryDate,lengthType,conversationId,mood,summary,createdAt);

@override
String toString() {
  return 'DiaryEntry(id: $id, userId: $userId, title: $title, content: $content, entryDate: $entryDate, lengthType: $lengthType, conversationId: $conversationId, mood: $mood, summary: $summary, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$DiaryEntryCopyWith<$Res> implements $DiaryEntryCopyWith<$Res> {
  factory _$DiaryEntryCopyWith(_DiaryEntry value, $Res Function(_DiaryEntry) _then) = __$DiaryEntryCopyWithImpl;
@override @useResult
$Res call({
 int id, int userId, String title, String content, DateTime entryDate, String lengthType, int? conversationId, String? mood, String? summary, DateTime createdAt
});




}
/// @nodoc
class __$DiaryEntryCopyWithImpl<$Res>
    implements _$DiaryEntryCopyWith<$Res> {
  __$DiaryEntryCopyWithImpl(this._self, this._then);

  final _DiaryEntry _self;
  final $Res Function(_DiaryEntry) _then;

/// Create a copy of DiaryEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? title = null,Object? content = null,Object? entryDate = null,Object? lengthType = null,Object? conversationId = freezed,Object? mood = freezed,Object? summary = freezed,Object? createdAt = null,}) {
  return _then(_DiaryEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,entryDate: null == entryDate ? _self.entryDate : entryDate // ignore: cast_nullable_to_non_nullable
as DateTime,lengthType: null == lengthType ? _self.lengthType : lengthType // ignore: cast_nullable_to_non_nullable
as String,conversationId: freezed == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as int?,mood: freezed == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$DiaryListResponse {

 List<DiaryEntry> get entries; int get total;
/// Create a copy of DiaryListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiaryListResponseCopyWith<DiaryListResponse> get copyWith => _$DiaryListResponseCopyWithImpl<DiaryListResponse>(this as DiaryListResponse, _$identity);

  /// Serializes this DiaryListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiaryListResponse&&const DeepCollectionEquality().equals(other.entries, entries)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(entries),total);

@override
String toString() {
  return 'DiaryListResponse(entries: $entries, total: $total)';
}


}

/// @nodoc
abstract mixin class $DiaryListResponseCopyWith<$Res>  {
  factory $DiaryListResponseCopyWith(DiaryListResponse value, $Res Function(DiaryListResponse) _then) = _$DiaryListResponseCopyWithImpl;
@useResult
$Res call({
 List<DiaryEntry> entries, int total
});




}
/// @nodoc
class _$DiaryListResponseCopyWithImpl<$Res>
    implements $DiaryListResponseCopyWith<$Res> {
  _$DiaryListResponseCopyWithImpl(this._self, this._then);

  final DiaryListResponse _self;
  final $Res Function(DiaryListResponse) _then;

/// Create a copy of DiaryListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entries = null,Object? total = null,}) {
  return _then(_self.copyWith(
entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<DiaryEntry>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DiaryListResponse].
extension DiaryListResponsePatterns on DiaryListResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiaryListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiaryListResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiaryListResponse value)  $default,){
final _that = this;
switch (_that) {
case _DiaryListResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiaryListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DiaryListResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DiaryEntry> entries,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiaryListResponse() when $default != null:
return $default(_that.entries,_that.total);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DiaryEntry> entries,  int total)  $default,) {final _that = this;
switch (_that) {
case _DiaryListResponse():
return $default(_that.entries,_that.total);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DiaryEntry> entries,  int total)?  $default,) {final _that = this;
switch (_that) {
case _DiaryListResponse() when $default != null:
return $default(_that.entries,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DiaryListResponse implements DiaryListResponse {
  const _DiaryListResponse({required final  List<DiaryEntry> entries, required this.total}): _entries = entries;
  factory _DiaryListResponse.fromJson(Map<String, dynamic> json) => _$DiaryListResponseFromJson(json);

 final  List<DiaryEntry> _entries;
@override List<DiaryEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

@override final  int total;

/// Create a copy of DiaryListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiaryListResponseCopyWith<_DiaryListResponse> get copyWith => __$DiaryListResponseCopyWithImpl<_DiaryListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DiaryListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiaryListResponse&&const DeepCollectionEquality().equals(other._entries, _entries)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_entries),total);

@override
String toString() {
  return 'DiaryListResponse(entries: $entries, total: $total)';
}


}

/// @nodoc
abstract mixin class _$DiaryListResponseCopyWith<$Res> implements $DiaryListResponseCopyWith<$Res> {
  factory _$DiaryListResponseCopyWith(_DiaryListResponse value, $Res Function(_DiaryListResponse) _then) = __$DiaryListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<DiaryEntry> entries, int total
});




}
/// @nodoc
class __$DiaryListResponseCopyWithImpl<$Res>
    implements _$DiaryListResponseCopyWith<$Res> {
  __$DiaryListResponseCopyWithImpl(this._self, this._then);

  final _DiaryListResponse _self;
  final $Res Function(_DiaryListResponse) _then;

/// Create a copy of DiaryListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entries = null,Object? total = null,}) {
  return _then(_DiaryListResponse(
entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<DiaryEntry>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
