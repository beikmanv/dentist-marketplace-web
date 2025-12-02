// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LabworkRequest {

@DocumentIdField() String get id; String get senderId; String get recipientId; DateTime get createdAt; DateTime get updatedAt; DateTime get requiredAt; LabworkStatus get status; String get idemKey; String? get note;
/// Create a copy of LabworkRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabworkRequestCopyWith<LabworkRequest> get copyWith => _$LabworkRequestCopyWithImpl<LabworkRequest>(this as LabworkRequest, _$identity);

  /// Serializes this LabworkRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabworkRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.recipientId, recipientId) || other.recipientId == recipientId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.requiredAt, requiredAt) || other.requiredAt == requiredAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.idemKey, idemKey) || other.idemKey == idemKey)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,senderId,recipientId,createdAt,updatedAt,requiredAt,status,idemKey,note);

@override
String toString() {
  return 'LabworkRequest(id: $id, senderId: $senderId, recipientId: $recipientId, createdAt: $createdAt, updatedAt: $updatedAt, requiredAt: $requiredAt, status: $status, idemKey: $idemKey, note: $note)';
}


}

/// @nodoc
abstract mixin class $LabworkRequestCopyWith<$Res>  {
  factory $LabworkRequestCopyWith(LabworkRequest value, $Res Function(LabworkRequest) _then) = _$LabworkRequestCopyWithImpl;
@useResult
$Res call({
@DocumentIdField() String id, String senderId, String recipientId, DateTime createdAt, DateTime updatedAt, DateTime requiredAt, LabworkStatus status, String idemKey, String? note
});




}
/// @nodoc
class _$LabworkRequestCopyWithImpl<$Res>
    implements $LabworkRequestCopyWith<$Res> {
  _$LabworkRequestCopyWithImpl(this._self, this._then);

  final LabworkRequest _self;
  final $Res Function(LabworkRequest) _then;

/// Create a copy of LabworkRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? senderId = null,Object? recipientId = null,Object? createdAt = null,Object? updatedAt = null,Object? requiredAt = null,Object? status = null,Object? idemKey = null,Object? note = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,recipientId: null == recipientId ? _self.recipientId : recipientId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,requiredAt: null == requiredAt ? _self.requiredAt : requiredAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LabworkStatus,idemKey: null == idemKey ? _self.idemKey : idemKey // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LabworkRequest].
extension LabworkRequestPatterns on LabworkRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LabworkRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LabworkRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LabworkRequest value)  $default,){
final _that = this;
switch (_that) {
case _LabworkRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LabworkRequest value)?  $default,){
final _that = this;
switch (_that) {
case _LabworkRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@DocumentIdField()  String id,  String senderId,  String recipientId,  DateTime createdAt,  DateTime updatedAt,  DateTime requiredAt,  LabworkStatus status,  String idemKey,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LabworkRequest() when $default != null:
return $default(_that.id,_that.senderId,_that.recipientId,_that.createdAt,_that.updatedAt,_that.requiredAt,_that.status,_that.idemKey,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@DocumentIdField()  String id,  String senderId,  String recipientId,  DateTime createdAt,  DateTime updatedAt,  DateTime requiredAt,  LabworkStatus status,  String idemKey,  String? note)  $default,) {final _that = this;
switch (_that) {
case _LabworkRequest():
return $default(_that.id,_that.senderId,_that.recipientId,_that.createdAt,_that.updatedAt,_that.requiredAt,_that.status,_that.idemKey,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@DocumentIdField()  String id,  String senderId,  String recipientId,  DateTime createdAt,  DateTime updatedAt,  DateTime requiredAt,  LabworkStatus status,  String idemKey,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _LabworkRequest() when $default != null:
return $default(_that.id,_that.senderId,_that.recipientId,_that.createdAt,_that.updatedAt,_that.requiredAt,_that.status,_that.idemKey,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LabworkRequest extends LabworkRequest {
  const _LabworkRequest({@DocumentIdField() required this.id, required this.senderId, required this.recipientId, required this.createdAt, required this.updatedAt, required this.requiredAt, required this.status, required this.idemKey, this.note}): super._();
  factory _LabworkRequest.fromJson(Map<String, dynamic> json) => _$LabworkRequestFromJson(json);

@override@DocumentIdField() final  String id;
@override final  String senderId;
@override final  String recipientId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  DateTime requiredAt;
@override final  LabworkStatus status;
@override final  String idemKey;
@override final  String? note;

/// Create a copy of LabworkRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabworkRequestCopyWith<_LabworkRequest> get copyWith => __$LabworkRequestCopyWithImpl<_LabworkRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LabworkRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabworkRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.recipientId, recipientId) || other.recipientId == recipientId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.requiredAt, requiredAt) || other.requiredAt == requiredAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.idemKey, idemKey) || other.idemKey == idemKey)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,senderId,recipientId,createdAt,updatedAt,requiredAt,status,idemKey,note);

@override
String toString() {
  return 'LabworkRequest(id: $id, senderId: $senderId, recipientId: $recipientId, createdAt: $createdAt, updatedAt: $updatedAt, requiredAt: $requiredAt, status: $status, idemKey: $idemKey, note: $note)';
}


}

/// @nodoc
abstract mixin class _$LabworkRequestCopyWith<$Res> implements $LabworkRequestCopyWith<$Res> {
  factory _$LabworkRequestCopyWith(_LabworkRequest value, $Res Function(_LabworkRequest) _then) = __$LabworkRequestCopyWithImpl;
@override @useResult
$Res call({
@DocumentIdField() String id, String senderId, String recipientId, DateTime createdAt, DateTime updatedAt, DateTime requiredAt, LabworkStatus status, String idemKey, String? note
});




}
/// @nodoc
class __$LabworkRequestCopyWithImpl<$Res>
    implements _$LabworkRequestCopyWith<$Res> {
  __$LabworkRequestCopyWithImpl(this._self, this._then);

  final _LabworkRequest _self;
  final $Res Function(_LabworkRequest) _then;

/// Create a copy of LabworkRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? senderId = null,Object? recipientId = null,Object? createdAt = null,Object? updatedAt = null,Object? requiredAt = null,Object? status = null,Object? idemKey = null,Object? note = freezed,}) {
  return _then(_LabworkRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,recipientId: null == recipientId ? _self.recipientId : recipientId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,requiredAt: null == requiredAt ? _self.requiredAt : requiredAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LabworkStatus,idemKey: null == idemKey ? _self.idemKey : idemKey // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MaterialsRequest {

@DocumentIdField() String get id; String get senderId; DateTime get createdAt; DateTime get updatedAt; DateTime get requiredAt; MaterialsStatus get status; String get idemKey; List<MaterialOrder>? get materials; double get catchmentAreaKm;@JsonKey(toJson: locationToJson, fromJson: locationFromJson) Location? get destination; String? get recipientId; String? get note;
/// Create a copy of MaterialsRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaterialsRequestCopyWith<MaterialsRequest> get copyWith => _$MaterialsRequestCopyWithImpl<MaterialsRequest>(this as MaterialsRequest, _$identity);

  /// Serializes this MaterialsRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaterialsRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.requiredAt, requiredAt) || other.requiredAt == requiredAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.idemKey, idemKey) || other.idemKey == idemKey)&&const DeepCollectionEquality().equals(other.materials, materials)&&(identical(other.catchmentAreaKm, catchmentAreaKm) || other.catchmentAreaKm == catchmentAreaKm)&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.recipientId, recipientId) || other.recipientId == recipientId)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,senderId,createdAt,updatedAt,requiredAt,status,idemKey,const DeepCollectionEquality().hash(materials),catchmentAreaKm,destination,recipientId,note);

@override
String toString() {
  return 'MaterialsRequest(id: $id, senderId: $senderId, createdAt: $createdAt, updatedAt: $updatedAt, requiredAt: $requiredAt, status: $status, idemKey: $idemKey, materials: $materials, catchmentAreaKm: $catchmentAreaKm, destination: $destination, recipientId: $recipientId, note: $note)';
}


}

/// @nodoc
abstract mixin class $MaterialsRequestCopyWith<$Res>  {
  factory $MaterialsRequestCopyWith(MaterialsRequest value, $Res Function(MaterialsRequest) _then) = _$MaterialsRequestCopyWithImpl;
@useResult
$Res call({
@DocumentIdField() String id, String senderId, DateTime createdAt, DateTime updatedAt, DateTime requiredAt, MaterialsStatus status, String idemKey, List<MaterialOrder>? materials, double catchmentAreaKm,@JsonKey(toJson: locationToJson, fromJson: locationFromJson) Location? destination, String? recipientId, String? note
});


$LocationCopyWith<$Res>? get destination;

}
/// @nodoc
class _$MaterialsRequestCopyWithImpl<$Res>
    implements $MaterialsRequestCopyWith<$Res> {
  _$MaterialsRequestCopyWithImpl(this._self, this._then);

  final MaterialsRequest _self;
  final $Res Function(MaterialsRequest) _then;

/// Create a copy of MaterialsRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? senderId = null,Object? createdAt = null,Object? updatedAt = null,Object? requiredAt = null,Object? status = null,Object? idemKey = null,Object? materials = freezed,Object? catchmentAreaKm = null,Object? destination = freezed,Object? recipientId = freezed,Object? note = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,requiredAt: null == requiredAt ? _self.requiredAt : requiredAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MaterialsStatus,idemKey: null == idemKey ? _self.idemKey : idemKey // ignore: cast_nullable_to_non_nullable
as String,materials: freezed == materials ? _self.materials : materials // ignore: cast_nullable_to_non_nullable
as List<MaterialOrder>?,catchmentAreaKm: null == catchmentAreaKm ? _self.catchmentAreaKm : catchmentAreaKm // ignore: cast_nullable_to_non_nullable
as double,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as Location?,recipientId: freezed == recipientId ? _self.recipientId : recipientId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of MaterialsRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationCopyWith<$Res>? get destination {
    if (_self.destination == null) {
    return null;
  }

  return $LocationCopyWith<$Res>(_self.destination!, (value) {
    return _then(_self.copyWith(destination: value));
  });
}
}


/// Adds pattern-matching-related methods to [MaterialsRequest].
extension MaterialsRequestPatterns on MaterialsRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaterialsRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaterialsRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaterialsRequest value)  $default,){
final _that = this;
switch (_that) {
case _MaterialsRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaterialsRequest value)?  $default,){
final _that = this;
switch (_that) {
case _MaterialsRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@DocumentIdField()  String id,  String senderId,  DateTime createdAt,  DateTime updatedAt,  DateTime requiredAt,  MaterialsStatus status,  String idemKey,  List<MaterialOrder>? materials,  double catchmentAreaKm, @JsonKey(toJson: locationToJson, fromJson: locationFromJson)  Location? destination,  String? recipientId,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaterialsRequest() when $default != null:
return $default(_that.id,_that.senderId,_that.createdAt,_that.updatedAt,_that.requiredAt,_that.status,_that.idemKey,_that.materials,_that.catchmentAreaKm,_that.destination,_that.recipientId,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@DocumentIdField()  String id,  String senderId,  DateTime createdAt,  DateTime updatedAt,  DateTime requiredAt,  MaterialsStatus status,  String idemKey,  List<MaterialOrder>? materials,  double catchmentAreaKm, @JsonKey(toJson: locationToJson, fromJson: locationFromJson)  Location? destination,  String? recipientId,  String? note)  $default,) {final _that = this;
switch (_that) {
case _MaterialsRequest():
return $default(_that.id,_that.senderId,_that.createdAt,_that.updatedAt,_that.requiredAt,_that.status,_that.idemKey,_that.materials,_that.catchmentAreaKm,_that.destination,_that.recipientId,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@DocumentIdField()  String id,  String senderId,  DateTime createdAt,  DateTime updatedAt,  DateTime requiredAt,  MaterialsStatus status,  String idemKey,  List<MaterialOrder>? materials,  double catchmentAreaKm, @JsonKey(toJson: locationToJson, fromJson: locationFromJson)  Location? destination,  String? recipientId,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _MaterialsRequest() when $default != null:
return $default(_that.id,_that.senderId,_that.createdAt,_that.updatedAt,_that.requiredAt,_that.status,_that.idemKey,_that.materials,_that.catchmentAreaKm,_that.destination,_that.recipientId,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaterialsRequest extends MaterialsRequest {
  const _MaterialsRequest({@DocumentIdField() required this.id, required this.senderId, required this.createdAt, required this.updatedAt, required this.requiredAt, required this.status, required this.idemKey, final  List<MaterialOrder>? materials = const [], this.catchmentAreaKm = 20.0, @JsonKey(toJson: locationToJson, fromJson: locationFromJson) this.destination, this.recipientId, this.note}): _materials = materials,super._();
  factory _MaterialsRequest.fromJson(Map<String, dynamic> json) => _$MaterialsRequestFromJson(json);

@override@DocumentIdField() final  String id;
@override final  String senderId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  DateTime requiredAt;
@override final  MaterialsStatus status;
@override final  String idemKey;
 final  List<MaterialOrder>? _materials;
@override@JsonKey() List<MaterialOrder>? get materials {
  final value = _materials;
  if (value == null) return null;
  if (_materials is EqualUnmodifiableListView) return _materials;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey() final  double catchmentAreaKm;
@override@JsonKey(toJson: locationToJson, fromJson: locationFromJson) final  Location? destination;
@override final  String? recipientId;
@override final  String? note;

/// Create a copy of MaterialsRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaterialsRequestCopyWith<_MaterialsRequest> get copyWith => __$MaterialsRequestCopyWithImpl<_MaterialsRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaterialsRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaterialsRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.requiredAt, requiredAt) || other.requiredAt == requiredAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.idemKey, idemKey) || other.idemKey == idemKey)&&const DeepCollectionEquality().equals(other._materials, _materials)&&(identical(other.catchmentAreaKm, catchmentAreaKm) || other.catchmentAreaKm == catchmentAreaKm)&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.recipientId, recipientId) || other.recipientId == recipientId)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,senderId,createdAt,updatedAt,requiredAt,status,idemKey,const DeepCollectionEquality().hash(_materials),catchmentAreaKm,destination,recipientId,note);

@override
String toString() {
  return 'MaterialsRequest(id: $id, senderId: $senderId, createdAt: $createdAt, updatedAt: $updatedAt, requiredAt: $requiredAt, status: $status, idemKey: $idemKey, materials: $materials, catchmentAreaKm: $catchmentAreaKm, destination: $destination, recipientId: $recipientId, note: $note)';
}


}

/// @nodoc
abstract mixin class _$MaterialsRequestCopyWith<$Res> implements $MaterialsRequestCopyWith<$Res> {
  factory _$MaterialsRequestCopyWith(_MaterialsRequest value, $Res Function(_MaterialsRequest) _then) = __$MaterialsRequestCopyWithImpl;
@override @useResult
$Res call({
@DocumentIdField() String id, String senderId, DateTime createdAt, DateTime updatedAt, DateTime requiredAt, MaterialsStatus status, String idemKey, List<MaterialOrder>? materials, double catchmentAreaKm,@JsonKey(toJson: locationToJson, fromJson: locationFromJson) Location? destination, String? recipientId, String? note
});


@override $LocationCopyWith<$Res>? get destination;

}
/// @nodoc
class __$MaterialsRequestCopyWithImpl<$Res>
    implements _$MaterialsRequestCopyWith<$Res> {
  __$MaterialsRequestCopyWithImpl(this._self, this._then);

  final _MaterialsRequest _self;
  final $Res Function(_MaterialsRequest) _then;

/// Create a copy of MaterialsRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? senderId = null,Object? createdAt = null,Object? updatedAt = null,Object? requiredAt = null,Object? status = null,Object? idemKey = null,Object? materials = freezed,Object? catchmentAreaKm = null,Object? destination = freezed,Object? recipientId = freezed,Object? note = freezed,}) {
  return _then(_MaterialsRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,requiredAt: null == requiredAt ? _self.requiredAt : requiredAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MaterialsStatus,idemKey: null == idemKey ? _self.idemKey : idemKey // ignore: cast_nullable_to_non_nullable
as String,materials: freezed == materials ? _self._materials : materials // ignore: cast_nullable_to_non_nullable
as List<MaterialOrder>?,catchmentAreaKm: null == catchmentAreaKm ? _self.catchmentAreaKm : catchmentAreaKm // ignore: cast_nullable_to_non_nullable
as double,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as Location?,recipientId: freezed == recipientId ? _self.recipientId : recipientId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of MaterialsRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationCopyWith<$Res>? get destination {
    if (_self.destination == null) {
    return null;
  }

  return $LocationCopyWith<$Res>(_self.destination!, (value) {
    return _then(_self.copyWith(destination: value));
  });
}
}

// dart format on
