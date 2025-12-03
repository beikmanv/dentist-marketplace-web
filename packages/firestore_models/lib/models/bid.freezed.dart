// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bid.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Bid {

@DocumentIdField() String get id; String get requestId; String get senderId; int get subunitPrice; String get currency; Duration get deadline; String get idemKey; BidStatus get status; DateTime? get createdAt; DateTime? get updatedAt; String? get note;
/// Create a copy of Bid
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BidCopyWith<Bid> get copyWith => _$BidCopyWithImpl<Bid>(this as Bid, _$identity);

  /// Serializes this Bid to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Bid&&(identical(other.id, id) || other.id == id)&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.subunitPrice, subunitPrice) || other.subunitPrice == subunitPrice)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.idemKey, idemKey) || other.idemKey == idemKey)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,requestId,senderId,subunitPrice,currency,deadline,idemKey,status,createdAt,updatedAt,note);

@override
String toString() {
  return 'Bid(id: $id, requestId: $requestId, senderId: $senderId, subunitPrice: $subunitPrice, currency: $currency, deadline: $deadline, idemKey: $idemKey, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, note: $note)';
}


}

/// @nodoc
abstract mixin class $BidCopyWith<$Res>  {
  factory $BidCopyWith(Bid value, $Res Function(Bid) _then) = _$BidCopyWithImpl;
@useResult
$Res call({
@DocumentIdField() String id, String requestId, String senderId, int subunitPrice, String currency, Duration deadline, String idemKey, BidStatus status, DateTime? createdAt, DateTime? updatedAt, String? note
});




}
/// @nodoc
class _$BidCopyWithImpl<$Res>
    implements $BidCopyWith<$Res> {
  _$BidCopyWithImpl(this._self, this._then);

  final Bid _self;
  final $Res Function(Bid) _then;

/// Create a copy of Bid
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? requestId = null,Object? senderId = null,Object? subunitPrice = null,Object? currency = null,Object? deadline = null,Object? idemKey = null,Object? status = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? note = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,subunitPrice: null == subunitPrice ? _self.subunitPrice : subunitPrice // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,deadline: null == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as Duration,idemKey: null == idemKey ? _self.idemKey : idemKey // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BidStatus,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Bid].
extension BidPatterns on Bid {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Bid value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Bid() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Bid value)  $default,){
final _that = this;
switch (_that) {
case _Bid():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Bid value)?  $default,){
final _that = this;
switch (_that) {
case _Bid() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@DocumentIdField()  String id,  String requestId,  String senderId,  int subunitPrice,  String currency,  Duration deadline,  String idemKey,  BidStatus status,  DateTime? createdAt,  DateTime? updatedAt,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Bid() when $default != null:
return $default(_that.id,_that.requestId,_that.senderId,_that.subunitPrice,_that.currency,_that.deadline,_that.idemKey,_that.status,_that.createdAt,_that.updatedAt,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@DocumentIdField()  String id,  String requestId,  String senderId,  int subunitPrice,  String currency,  Duration deadline,  String idemKey,  BidStatus status,  DateTime? createdAt,  DateTime? updatedAt,  String? note)  $default,) {final _that = this;
switch (_that) {
case _Bid():
return $default(_that.id,_that.requestId,_that.senderId,_that.subunitPrice,_that.currency,_that.deadline,_that.idemKey,_that.status,_that.createdAt,_that.updatedAt,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@DocumentIdField()  String id,  String requestId,  String senderId,  int subunitPrice,  String currency,  Duration deadline,  String idemKey,  BidStatus status,  DateTime? createdAt,  DateTime? updatedAt,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _Bid() when $default != null:
return $default(_that.id,_that.requestId,_that.senderId,_that.subunitPrice,_that.currency,_that.deadline,_that.idemKey,_that.status,_that.createdAt,_that.updatedAt,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Bid implements Bid {
  const _Bid({@DocumentIdField() required this.id, required this.requestId, required this.senderId, required this.subunitPrice, required this.currency, required this.deadline, required this.idemKey, required this.status, this.createdAt, this.updatedAt, this.note});
  factory _Bid.fromJson(Map<String, dynamic> json) => _$BidFromJson(json);

@override@DocumentIdField() final  String id;
@override final  String requestId;
@override final  String senderId;
@override final  int subunitPrice;
@override final  String currency;
@override final  Duration deadline;
@override final  String idemKey;
@override final  BidStatus status;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;
@override final  String? note;

/// Create a copy of Bid
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BidCopyWith<_Bid> get copyWith => __$BidCopyWithImpl<_Bid>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BidToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Bid&&(identical(other.id, id) || other.id == id)&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.subunitPrice, subunitPrice) || other.subunitPrice == subunitPrice)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.idemKey, idemKey) || other.idemKey == idemKey)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,requestId,senderId,subunitPrice,currency,deadline,idemKey,status,createdAt,updatedAt,note);

@override
String toString() {
  return 'Bid(id: $id, requestId: $requestId, senderId: $senderId, subunitPrice: $subunitPrice, currency: $currency, deadline: $deadline, idemKey: $idemKey, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, note: $note)';
}


}

/// @nodoc
abstract mixin class _$BidCopyWith<$Res> implements $BidCopyWith<$Res> {
  factory _$BidCopyWith(_Bid value, $Res Function(_Bid) _then) = __$BidCopyWithImpl;
@override @useResult
$Res call({
@DocumentIdField() String id, String requestId, String senderId, int subunitPrice, String currency, Duration deadline, String idemKey, BidStatus status, DateTime? createdAt, DateTime? updatedAt, String? note
});




}
/// @nodoc
class __$BidCopyWithImpl<$Res>
    implements _$BidCopyWith<$Res> {
  __$BidCopyWithImpl(this._self, this._then);

  final _Bid _self;
  final $Res Function(_Bid) _then;

/// Create a copy of Bid
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? requestId = null,Object? senderId = null,Object? subunitPrice = null,Object? currency = null,Object? deadline = null,Object? idemKey = null,Object? status = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? note = freezed,}) {
  return _then(_Bid(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,requestId: null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,subunitPrice: null == subunitPrice ? _self.subunitPrice : subunitPrice // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,deadline: null == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as Duration,idemKey: null == idemKey ? _self.idemKey : idemKey // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BidStatus,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
