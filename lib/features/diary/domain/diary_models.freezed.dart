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

 int get id; String get role; String get content; String? get imageUrl; int? get imageId; DateTime get createdAt;
/// Create a copy of MessageResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageResponseCopyWith<MessageResponse> get copyWith => _$MessageResponseCopyWithImpl<MessageResponse>(this as MessageResponse, _$identity);

  /// Serializes this MessageResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.role, role) || other.role == role)&&(identical(other.content, content) || other.content == content)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.imageId, imageId) || other.imageId == imageId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,role,content,imageUrl,imageId,createdAt);

@override
String toString() {
  return 'MessageResponse(id: $id, role: $role, content: $content, imageUrl: $imageUrl, imageId: $imageId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $MessageResponseCopyWith<$Res>  {
  factory $MessageResponseCopyWith(MessageResponse value, $Res Function(MessageResponse) _then) = _$MessageResponseCopyWithImpl;
@useResult
$Res call({
 int id, String role, String content, String? imageUrl, int? imageId, DateTime createdAt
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? role = null,Object? content = null,Object? imageUrl = freezed,Object? imageId = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,imageId: freezed == imageId ? _self.imageId : imageId // ignore: cast_nullable_to_non_nullable
as int?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String role,  String content,  String? imageUrl,  int? imageId,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageResponse() when $default != null:
return $default(_that.id,_that.role,_that.content,_that.imageUrl,_that.imageId,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String role,  String content,  String? imageUrl,  int? imageId,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _MessageResponse():
return $default(_that.id,_that.role,_that.content,_that.imageUrl,_that.imageId,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String role,  String content,  String? imageUrl,  int? imageId,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _MessageResponse() when $default != null:
return $default(_that.id,_that.role,_that.content,_that.imageUrl,_that.imageId,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessageResponse implements MessageResponse {
  const _MessageResponse({required this.id, required this.role, required this.content, this.imageUrl, this.imageId, required this.createdAt});
  factory _MessageResponse.fromJson(Map<String, dynamic> json) => _$MessageResponseFromJson(json);

@override final  int id;
@override final  String role;
@override final  String content;
@override final  String? imageUrl;
@override final  int? imageId;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.role, role) || other.role == role)&&(identical(other.content, content) || other.content == content)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.imageId, imageId) || other.imageId == imageId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,role,content,imageUrl,imageId,createdAt);

@override
String toString() {
  return 'MessageResponse(id: $id, role: $role, content: $content, imageUrl: $imageUrl, imageId: $imageId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$MessageResponseCopyWith<$Res> implements $MessageResponseCopyWith<$Res> {
  factory _$MessageResponseCopyWith(_MessageResponse value, $Res Function(_MessageResponse) _then) = __$MessageResponseCopyWithImpl;
@override @useResult
$Res call({
 int id, String role, String content, String? imageUrl, int? imageId, DateTime createdAt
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? role = null,Object? content = null,Object? imageUrl = freezed,Object? imageId = freezed,Object? createdAt = null,}) {
  return _then(_MessageResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,imageId: freezed == imageId ? _self.imageId : imageId // ignore: cast_nullable_to_non_nullable
as int?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$PhotoQueueItem {

 int get id; int get imageId; String? get imageUrl; String get status; int? get similarGroup;
/// Create a copy of PhotoQueueItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoQueueItemCopyWith<PhotoQueueItem> get copyWith => _$PhotoQueueItemCopyWithImpl<PhotoQueueItem>(this as PhotoQueueItem, _$identity);

  /// Serializes this PhotoQueueItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoQueueItem&&(identical(other.id, id) || other.id == id)&&(identical(other.imageId, imageId) || other.imageId == imageId)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.status, status) || other.status == status)&&(identical(other.similarGroup, similarGroup) || other.similarGroup == similarGroup));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,imageId,imageUrl,status,similarGroup);

@override
String toString() {
  return 'PhotoQueueItem(id: $id, imageId: $imageId, imageUrl: $imageUrl, status: $status, similarGroup: $similarGroup)';
}


}

/// @nodoc
abstract mixin class $PhotoQueueItemCopyWith<$Res>  {
  factory $PhotoQueueItemCopyWith(PhotoQueueItem value, $Res Function(PhotoQueueItem) _then) = _$PhotoQueueItemCopyWithImpl;
@useResult
$Res call({
 int id, int imageId, String? imageUrl, String status, int? similarGroup
});




}
/// @nodoc
class _$PhotoQueueItemCopyWithImpl<$Res>
    implements $PhotoQueueItemCopyWith<$Res> {
  _$PhotoQueueItemCopyWithImpl(this._self, this._then);

  final PhotoQueueItem _self;
  final $Res Function(PhotoQueueItem) _then;

/// Create a copy of PhotoQueueItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? imageId = null,Object? imageUrl = freezed,Object? status = null,Object? similarGroup = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,imageId: null == imageId ? _self.imageId : imageId // ignore: cast_nullable_to_non_nullable
as int,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,similarGroup: freezed == similarGroup ? _self.similarGroup : similarGroup // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PhotoQueueItem].
extension PhotoQueueItemPatterns on PhotoQueueItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhotoQueueItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhotoQueueItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhotoQueueItem value)  $default,){
final _that = this;
switch (_that) {
case _PhotoQueueItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhotoQueueItem value)?  $default,){
final _that = this;
switch (_that) {
case _PhotoQueueItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int imageId,  String? imageUrl,  String status,  int? similarGroup)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhotoQueueItem() when $default != null:
return $default(_that.id,_that.imageId,_that.imageUrl,_that.status,_that.similarGroup);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int imageId,  String? imageUrl,  String status,  int? similarGroup)  $default,) {final _that = this;
switch (_that) {
case _PhotoQueueItem():
return $default(_that.id,_that.imageId,_that.imageUrl,_that.status,_that.similarGroup);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int imageId,  String? imageUrl,  String status,  int? similarGroup)?  $default,) {final _that = this;
switch (_that) {
case _PhotoQueueItem() when $default != null:
return $default(_that.id,_that.imageId,_that.imageUrl,_that.status,_that.similarGroup);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhotoQueueItem implements PhotoQueueItem {
  const _PhotoQueueItem({required this.id, required this.imageId, this.imageUrl, required this.status, this.similarGroup});
  factory _PhotoQueueItem.fromJson(Map<String, dynamic> json) => _$PhotoQueueItemFromJson(json);

@override final  int id;
@override final  int imageId;
@override final  String? imageUrl;
@override final  String status;
@override final  int? similarGroup;

/// Create a copy of PhotoQueueItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhotoQueueItemCopyWith<_PhotoQueueItem> get copyWith => __$PhotoQueueItemCopyWithImpl<_PhotoQueueItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhotoQueueItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhotoQueueItem&&(identical(other.id, id) || other.id == id)&&(identical(other.imageId, imageId) || other.imageId == imageId)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.status, status) || other.status == status)&&(identical(other.similarGroup, similarGroup) || other.similarGroup == similarGroup));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,imageId,imageUrl,status,similarGroup);

@override
String toString() {
  return 'PhotoQueueItem(id: $id, imageId: $imageId, imageUrl: $imageUrl, status: $status, similarGroup: $similarGroup)';
}


}

/// @nodoc
abstract mixin class _$PhotoQueueItemCopyWith<$Res> implements $PhotoQueueItemCopyWith<$Res> {
  factory _$PhotoQueueItemCopyWith(_PhotoQueueItem value, $Res Function(_PhotoQueueItem) _then) = __$PhotoQueueItemCopyWithImpl;
@override @useResult
$Res call({
 int id, int imageId, String? imageUrl, String status, int? similarGroup
});




}
/// @nodoc
class __$PhotoQueueItemCopyWithImpl<$Res>
    implements _$PhotoQueueItemCopyWith<$Res> {
  __$PhotoQueueItemCopyWithImpl(this._self, this._then);

  final _PhotoQueueItem _self;
  final $Res Function(_PhotoQueueItem) _then;

/// Create a copy of PhotoQueueItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? imageId = null,Object? imageUrl = freezed,Object? status = null,Object? similarGroup = freezed,}) {
  return _then(_PhotoQueueItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,imageId: null == imageId ? _self.imageId : imageId // ignore: cast_nullable_to_non_nullable
as int,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,similarGroup: freezed == similarGroup ? _self.similarGroup : similarGroup // ignore: cast_nullable_to_non_nullable
as int?,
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

 int get messageId; String get content; String? get imageUrl; DateTime get createdAt; ConversationQualityInfo? get qualityInfo; int? get currentFocusImageId; List<PhotoQueueItem> get photoQueue;
/// Create a copy of AiMessageResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiMessageResponseCopyWith<AiMessageResponse> get copyWith => _$AiMessageResponseCopyWithImpl<AiMessageResponse>(this as AiMessageResponse, _$identity);

  /// Serializes this AiMessageResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiMessageResponse&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.content, content) || other.content == content)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.qualityInfo, qualityInfo) || other.qualityInfo == qualityInfo)&&(identical(other.currentFocusImageId, currentFocusImageId) || other.currentFocusImageId == currentFocusImageId)&&const DeepCollectionEquality().equals(other.photoQueue, photoQueue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,messageId,content,imageUrl,createdAt,qualityInfo,currentFocusImageId,const DeepCollectionEquality().hash(photoQueue));

@override
String toString() {
  return 'AiMessageResponse(messageId: $messageId, content: $content, imageUrl: $imageUrl, createdAt: $createdAt, qualityInfo: $qualityInfo, currentFocusImageId: $currentFocusImageId, photoQueue: $photoQueue)';
}


}

/// @nodoc
abstract mixin class $AiMessageResponseCopyWith<$Res>  {
  factory $AiMessageResponseCopyWith(AiMessageResponse value, $Res Function(AiMessageResponse) _then) = _$AiMessageResponseCopyWithImpl;
@useResult
$Res call({
 int messageId, String content, String? imageUrl, DateTime createdAt, ConversationQualityInfo? qualityInfo, int? currentFocusImageId, List<PhotoQueueItem> photoQueue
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
@pragma('vm:prefer-inline') @override $Res call({Object? messageId = null,Object? content = null,Object? imageUrl = freezed,Object? createdAt = null,Object? qualityInfo = freezed,Object? currentFocusImageId = freezed,Object? photoQueue = null,}) {
  return _then(_self.copyWith(
messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,qualityInfo: freezed == qualityInfo ? _self.qualityInfo : qualityInfo // ignore: cast_nullable_to_non_nullable
as ConversationQualityInfo?,currentFocusImageId: freezed == currentFocusImageId ? _self.currentFocusImageId : currentFocusImageId // ignore: cast_nullable_to_non_nullable
as int?,photoQueue: null == photoQueue ? _self.photoQueue : photoQueue // ignore: cast_nullable_to_non_nullable
as List<PhotoQueueItem>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int messageId,  String content,  String? imageUrl,  DateTime createdAt,  ConversationQualityInfo? qualityInfo,  int? currentFocusImageId,  List<PhotoQueueItem> photoQueue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiMessageResponse() when $default != null:
return $default(_that.messageId,_that.content,_that.imageUrl,_that.createdAt,_that.qualityInfo,_that.currentFocusImageId,_that.photoQueue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int messageId,  String content,  String? imageUrl,  DateTime createdAt,  ConversationQualityInfo? qualityInfo,  int? currentFocusImageId,  List<PhotoQueueItem> photoQueue)  $default,) {final _that = this;
switch (_that) {
case _AiMessageResponse():
return $default(_that.messageId,_that.content,_that.imageUrl,_that.createdAt,_that.qualityInfo,_that.currentFocusImageId,_that.photoQueue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int messageId,  String content,  String? imageUrl,  DateTime createdAt,  ConversationQualityInfo? qualityInfo,  int? currentFocusImageId,  List<PhotoQueueItem> photoQueue)?  $default,) {final _that = this;
switch (_that) {
case _AiMessageResponse() when $default != null:
return $default(_that.messageId,_that.content,_that.imageUrl,_that.createdAt,_that.qualityInfo,_that.currentFocusImageId,_that.photoQueue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiMessageResponse implements AiMessageResponse {
  const _AiMessageResponse({required this.messageId, required this.content, this.imageUrl, required this.createdAt, this.qualityInfo, this.currentFocusImageId, final  List<PhotoQueueItem> photoQueue = const []}): _photoQueue = photoQueue;
  factory _AiMessageResponse.fromJson(Map<String, dynamic> json) => _$AiMessageResponseFromJson(json);

@override final  int messageId;
@override final  String content;
@override final  String? imageUrl;
@override final  DateTime createdAt;
@override final  ConversationQualityInfo? qualityInfo;
@override final  int? currentFocusImageId;
 final  List<PhotoQueueItem> _photoQueue;
@override@JsonKey() List<PhotoQueueItem> get photoQueue {
  if (_photoQueue is EqualUnmodifiableListView) return _photoQueue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photoQueue);
}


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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiMessageResponse&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.content, content) || other.content == content)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.qualityInfo, qualityInfo) || other.qualityInfo == qualityInfo)&&(identical(other.currentFocusImageId, currentFocusImageId) || other.currentFocusImageId == currentFocusImageId)&&const DeepCollectionEquality().equals(other._photoQueue, _photoQueue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,messageId,content,imageUrl,createdAt,qualityInfo,currentFocusImageId,const DeepCollectionEquality().hash(_photoQueue));

@override
String toString() {
  return 'AiMessageResponse(messageId: $messageId, content: $content, imageUrl: $imageUrl, createdAt: $createdAt, qualityInfo: $qualityInfo, currentFocusImageId: $currentFocusImageId, photoQueue: $photoQueue)';
}


}

/// @nodoc
abstract mixin class _$AiMessageResponseCopyWith<$Res> implements $AiMessageResponseCopyWith<$Res> {
  factory _$AiMessageResponseCopyWith(_AiMessageResponse value, $Res Function(_AiMessageResponse) _then) = __$AiMessageResponseCopyWithImpl;
@override @useResult
$Res call({
 int messageId, String content, String? imageUrl, DateTime createdAt, ConversationQualityInfo? qualityInfo, int? currentFocusImageId, List<PhotoQueueItem> photoQueue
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
@override @pragma('vm:prefer-inline') $Res call({Object? messageId = null,Object? content = null,Object? imageUrl = freezed,Object? createdAt = null,Object? qualityInfo = freezed,Object? currentFocusImageId = freezed,Object? photoQueue = null,}) {
  return _then(_AiMessageResponse(
messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,qualityInfo: freezed == qualityInfo ? _self.qualityInfo : qualityInfo // ignore: cast_nullable_to_non_nullable
as ConversationQualityInfo?,currentFocusImageId: freezed == currentFocusImageId ? _self.currentFocusImageId : currentFocusImageId // ignore: cast_nullable_to_non_nullable
as int?,photoQueue: null == photoQueue ? _self._photoQueue : photoQueue // ignore: cast_nullable_to_non_nullable
as List<PhotoQueueItem>,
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
mixin _$ImageUploadResponse {

 int get imageId; String get imageUrl; String? get message;
/// Create a copy of ImageUploadResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageUploadResponseCopyWith<ImageUploadResponse> get copyWith => _$ImageUploadResponseCopyWithImpl<ImageUploadResponse>(this as ImageUploadResponse, _$identity);

  /// Serializes this ImageUploadResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageUploadResponse&&(identical(other.imageId, imageId) || other.imageId == imageId)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,imageId,imageUrl,message);

@override
String toString() {
  return 'ImageUploadResponse(imageId: $imageId, imageUrl: $imageUrl, message: $message)';
}


}

/// @nodoc
abstract mixin class $ImageUploadResponseCopyWith<$Res>  {
  factory $ImageUploadResponseCopyWith(ImageUploadResponse value, $Res Function(ImageUploadResponse) _then) = _$ImageUploadResponseCopyWithImpl;
@useResult
$Res call({
 int imageId, String imageUrl, String? message
});




}
/// @nodoc
class _$ImageUploadResponseCopyWithImpl<$Res>
    implements $ImageUploadResponseCopyWith<$Res> {
  _$ImageUploadResponseCopyWithImpl(this._self, this._then);

  final ImageUploadResponse _self;
  final $Res Function(ImageUploadResponse) _then;

/// Create a copy of ImageUploadResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imageId = null,Object? imageUrl = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
imageId: null == imageId ? _self.imageId : imageId // ignore: cast_nullable_to_non_nullable
as int,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ImageUploadResponse].
extension ImageUploadResponsePatterns on ImageUploadResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageUploadResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageUploadResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageUploadResponse value)  $default,){
final _that = this;
switch (_that) {
case _ImageUploadResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageUploadResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ImageUploadResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int imageId,  String imageUrl,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImageUploadResponse() when $default != null:
return $default(_that.imageId,_that.imageUrl,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int imageId,  String imageUrl,  String? message)  $default,) {final _that = this;
switch (_that) {
case _ImageUploadResponse():
return $default(_that.imageId,_that.imageUrl,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int imageId,  String imageUrl,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _ImageUploadResponse() when $default != null:
return $default(_that.imageId,_that.imageUrl,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImageUploadResponse implements ImageUploadResponse {
  const _ImageUploadResponse({required this.imageId, required this.imageUrl, this.message});
  factory _ImageUploadResponse.fromJson(Map<String, dynamic> json) => _$ImageUploadResponseFromJson(json);

@override final  int imageId;
@override final  String imageUrl;
@override final  String? message;

/// Create a copy of ImageUploadResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageUploadResponseCopyWith<_ImageUploadResponse> get copyWith => __$ImageUploadResponseCopyWithImpl<_ImageUploadResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImageUploadResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageUploadResponse&&(identical(other.imageId, imageId) || other.imageId == imageId)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,imageId,imageUrl,message);

@override
String toString() {
  return 'ImageUploadResponse(imageId: $imageId, imageUrl: $imageUrl, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ImageUploadResponseCopyWith<$Res> implements $ImageUploadResponseCopyWith<$Res> {
  factory _$ImageUploadResponseCopyWith(_ImageUploadResponse value, $Res Function(_ImageUploadResponse) _then) = __$ImageUploadResponseCopyWithImpl;
@override @useResult
$Res call({
 int imageId, String imageUrl, String? message
});




}
/// @nodoc
class __$ImageUploadResponseCopyWithImpl<$Res>
    implements _$ImageUploadResponseCopyWith<$Res> {
  __$ImageUploadResponseCopyWithImpl(this._self, this._then);

  final _ImageUploadResponse _self;
  final $Res Function(_ImageUploadResponse) _then;

/// Create a copy of ImageUploadResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imageId = null,Object? imageUrl = null,Object? message = freezed,}) {
  return _then(_ImageUploadResponse(
imageId: null == imageId ? _self.imageId : imageId // ignore: cast_nullable_to_non_nullable
as int,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DiaryPhoto {

 int get imageId; String get imageUrl; int get sortOrder; String? get aiCaption;
/// Create a copy of DiaryPhoto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiaryPhotoCopyWith<DiaryPhoto> get copyWith => _$DiaryPhotoCopyWithImpl<DiaryPhoto>(this as DiaryPhoto, _$identity);

  /// Serializes this DiaryPhoto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiaryPhoto&&(identical(other.imageId, imageId) || other.imageId == imageId)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.aiCaption, aiCaption) || other.aiCaption == aiCaption));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,imageId,imageUrl,sortOrder,aiCaption);

@override
String toString() {
  return 'DiaryPhoto(imageId: $imageId, imageUrl: $imageUrl, sortOrder: $sortOrder, aiCaption: $aiCaption)';
}


}

/// @nodoc
abstract mixin class $DiaryPhotoCopyWith<$Res>  {
  factory $DiaryPhotoCopyWith(DiaryPhoto value, $Res Function(DiaryPhoto) _then) = _$DiaryPhotoCopyWithImpl;
@useResult
$Res call({
 int imageId, String imageUrl, int sortOrder, String? aiCaption
});




}
/// @nodoc
class _$DiaryPhotoCopyWithImpl<$Res>
    implements $DiaryPhotoCopyWith<$Res> {
  _$DiaryPhotoCopyWithImpl(this._self, this._then);

  final DiaryPhoto _self;
  final $Res Function(DiaryPhoto) _then;

/// Create a copy of DiaryPhoto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imageId = null,Object? imageUrl = null,Object? sortOrder = null,Object? aiCaption = freezed,}) {
  return _then(_self.copyWith(
imageId: null == imageId ? _self.imageId : imageId // ignore: cast_nullable_to_non_nullable
as int,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,aiCaption: freezed == aiCaption ? _self.aiCaption : aiCaption // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DiaryPhoto].
extension DiaryPhotoPatterns on DiaryPhoto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiaryPhoto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiaryPhoto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiaryPhoto value)  $default,){
final _that = this;
switch (_that) {
case _DiaryPhoto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiaryPhoto value)?  $default,){
final _that = this;
switch (_that) {
case _DiaryPhoto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int imageId,  String imageUrl,  int sortOrder,  String? aiCaption)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiaryPhoto() when $default != null:
return $default(_that.imageId,_that.imageUrl,_that.sortOrder,_that.aiCaption);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int imageId,  String imageUrl,  int sortOrder,  String? aiCaption)  $default,) {final _that = this;
switch (_that) {
case _DiaryPhoto():
return $default(_that.imageId,_that.imageUrl,_that.sortOrder,_that.aiCaption);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int imageId,  String imageUrl,  int sortOrder,  String? aiCaption)?  $default,) {final _that = this;
switch (_that) {
case _DiaryPhoto() when $default != null:
return $default(_that.imageId,_that.imageUrl,_that.sortOrder,_that.aiCaption);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DiaryPhoto implements DiaryPhoto {
  const _DiaryPhoto({required this.imageId, required this.imageUrl, required this.sortOrder, this.aiCaption});
  factory _DiaryPhoto.fromJson(Map<String, dynamic> json) => _$DiaryPhotoFromJson(json);

@override final  int imageId;
@override final  String imageUrl;
@override final  int sortOrder;
@override final  String? aiCaption;

/// Create a copy of DiaryPhoto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiaryPhotoCopyWith<_DiaryPhoto> get copyWith => __$DiaryPhotoCopyWithImpl<_DiaryPhoto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DiaryPhotoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiaryPhoto&&(identical(other.imageId, imageId) || other.imageId == imageId)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.aiCaption, aiCaption) || other.aiCaption == aiCaption));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,imageId,imageUrl,sortOrder,aiCaption);

@override
String toString() {
  return 'DiaryPhoto(imageId: $imageId, imageUrl: $imageUrl, sortOrder: $sortOrder, aiCaption: $aiCaption)';
}


}

/// @nodoc
abstract mixin class _$DiaryPhotoCopyWith<$Res> implements $DiaryPhotoCopyWith<$Res> {
  factory _$DiaryPhotoCopyWith(_DiaryPhoto value, $Res Function(_DiaryPhoto) _then) = __$DiaryPhotoCopyWithImpl;
@override @useResult
$Res call({
 int imageId, String imageUrl, int sortOrder, String? aiCaption
});




}
/// @nodoc
class __$DiaryPhotoCopyWithImpl<$Res>
    implements _$DiaryPhotoCopyWith<$Res> {
  __$DiaryPhotoCopyWithImpl(this._self, this._then);

  final _DiaryPhoto _self;
  final $Res Function(_DiaryPhoto) _then;

/// Create a copy of DiaryPhoto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imageId = null,Object? imageUrl = null,Object? sortOrder = null,Object? aiCaption = freezed,}) {
  return _then(_DiaryPhoto(
imageId: null == imageId ? _self.imageId : imageId // ignore: cast_nullable_to_non_nullable
as int,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,aiCaption: freezed == aiCaption ? _self.aiCaption : aiCaption // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DiaryEntry {

 int get id; int get userId; String get title; String get content; DateTime get entryDate; String get lengthType;// "summary" | "normal" | "detailed"
 int? get conversationId; String? get mood;// "긍정적" | "부정적" | "중립" | "복합적"
 String? get summary; String get source; List<String>? get tags; List<DiaryPhoto> get photos; int get photoCount; DateTime get createdAt;
/// Create a copy of DiaryEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiaryEntryCopyWith<DiaryEntry> get copyWith => _$DiaryEntryCopyWithImpl<DiaryEntry>(this as DiaryEntry, _$identity);

  /// Serializes this DiaryEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiaryEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.entryDate, entryDate) || other.entryDate == entryDate)&&(identical(other.lengthType, lengthType) || other.lengthType == lengthType)&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other.tags, tags)&&const DeepCollectionEquality().equals(other.photos, photos)&&(identical(other.photoCount, photoCount) || other.photoCount == photoCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,title,content,entryDate,lengthType,conversationId,mood,summary,source,const DeepCollectionEquality().hash(tags),const DeepCollectionEquality().hash(photos),photoCount,createdAt);

@override
String toString() {
  return 'DiaryEntry(id: $id, userId: $userId, title: $title, content: $content, entryDate: $entryDate, lengthType: $lengthType, conversationId: $conversationId, mood: $mood, summary: $summary, source: $source, tags: $tags, photos: $photos, photoCount: $photoCount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $DiaryEntryCopyWith<$Res>  {
  factory $DiaryEntryCopyWith(DiaryEntry value, $Res Function(DiaryEntry) _then) = _$DiaryEntryCopyWithImpl;
@useResult
$Res call({
 int id, int userId, String title, String content, DateTime entryDate, String lengthType, int? conversationId, String? mood, String? summary, String source, List<String>? tags, List<DiaryPhoto> photos, int photoCount, DateTime createdAt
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? title = null,Object? content = null,Object? entryDate = null,Object? lengthType = null,Object? conversationId = freezed,Object? mood = freezed,Object? summary = freezed,Object? source = null,Object? tags = freezed,Object? photos = null,Object? photoCount = null,Object? createdAt = null,}) {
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
as String?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>?,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<DiaryPhoto>,photoCount: null == photoCount ? _self.photoCount : photoCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int userId,  String title,  String content,  DateTime entryDate,  String lengthType,  int? conversationId,  String? mood,  String? summary,  String source,  List<String>? tags,  List<DiaryPhoto> photos,  int photoCount,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
return $default(_that.id,_that.userId,_that.title,_that.content,_that.entryDate,_that.lengthType,_that.conversationId,_that.mood,_that.summary,_that.source,_that.tags,_that.photos,_that.photoCount,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int userId,  String title,  String content,  DateTime entryDate,  String lengthType,  int? conversationId,  String? mood,  String? summary,  String source,  List<String>? tags,  List<DiaryPhoto> photos,  int photoCount,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _DiaryEntry():
return $default(_that.id,_that.userId,_that.title,_that.content,_that.entryDate,_that.lengthType,_that.conversationId,_that.mood,_that.summary,_that.source,_that.tags,_that.photos,_that.photoCount,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int userId,  String title,  String content,  DateTime entryDate,  String lengthType,  int? conversationId,  String? mood,  String? summary,  String source,  List<String>? tags,  List<DiaryPhoto> photos,  int photoCount,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
return $default(_that.id,_that.userId,_that.title,_that.content,_that.entryDate,_that.lengthType,_that.conversationId,_that.mood,_that.summary,_that.source,_that.tags,_that.photos,_that.photoCount,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DiaryEntry implements DiaryEntry {
  const _DiaryEntry({required this.id, required this.userId, required this.title, required this.content, required this.entryDate, required this.lengthType, this.conversationId, this.mood, this.summary, this.source = 'conversation', final  List<String>? tags, final  List<DiaryPhoto> photos = const [], this.photoCount = 0, required this.createdAt}): _tags = tags,_photos = photos;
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
@override@JsonKey() final  String source;
 final  List<String>? _tags;
@override List<String>? get tags {
  final value = _tags;
  if (value == null) return null;
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<DiaryPhoto> _photos;
@override@JsonKey() List<DiaryPhoto> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

@override@JsonKey() final  int photoCount;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiaryEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.entryDate, entryDate) || other.entryDate == entryDate)&&(identical(other.lengthType, lengthType) || other.lengthType == lengthType)&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other._tags, _tags)&&const DeepCollectionEquality().equals(other._photos, _photos)&&(identical(other.photoCount, photoCount) || other.photoCount == photoCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,title,content,entryDate,lengthType,conversationId,mood,summary,source,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_photos),photoCount,createdAt);

@override
String toString() {
  return 'DiaryEntry(id: $id, userId: $userId, title: $title, content: $content, entryDate: $entryDate, lengthType: $lengthType, conversationId: $conversationId, mood: $mood, summary: $summary, source: $source, tags: $tags, photos: $photos, photoCount: $photoCount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$DiaryEntryCopyWith<$Res> implements $DiaryEntryCopyWith<$Res> {
  factory _$DiaryEntryCopyWith(_DiaryEntry value, $Res Function(_DiaryEntry) _then) = __$DiaryEntryCopyWithImpl;
@override @useResult
$Res call({
 int id, int userId, String title, String content, DateTime entryDate, String lengthType, int? conversationId, String? mood, String? summary, String source, List<String>? tags, List<DiaryPhoto> photos, int photoCount, DateTime createdAt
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? title = null,Object? content = null,Object? entryDate = null,Object? lengthType = null,Object? conversationId = freezed,Object? mood = freezed,Object? summary = freezed,Object? source = null,Object? tags = freezed,Object? photos = null,Object? photoCount = null,Object? createdAt = null,}) {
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
as String?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,tags: freezed == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>?,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<DiaryPhoto>,photoCount: null == photoCount ? _self.photoCount : photoCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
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
