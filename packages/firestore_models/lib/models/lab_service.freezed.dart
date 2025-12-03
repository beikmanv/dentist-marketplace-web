// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lab_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LabService {

@DocumentIdField() String get id; String get name; int get subunitPrice; String get currency; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of LabService
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabServiceCopyWith<LabService> get copyWith => _$LabServiceCopyWithImpl<LabService>(this as LabService, _$identity);

  /// Serializes this LabService to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabService&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.subunitPrice, subunitPrice) || other.subunitPrice == subunitPrice)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,subunitPrice,currency,createdAt,updatedAt);

@override
String toString() {
  return 'LabService(id: $id, name: $name, subunitPrice: $subunitPrice, currency: $currency, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $LabServiceCopyWith<$Res>  {
  factory $LabServiceCopyWith(LabService value, $Res Function(LabService) _then) = _$LabServiceCopyWithImpl;
@useResult
$Res call({
@DocumentIdField() String id, String name, int subunitPrice, String currency, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$LabServiceCopyWithImpl<$Res>
    implements $LabServiceCopyWith<$Res> {
  _$LabServiceCopyWithImpl(this._self, this._then);

  final LabService _self;
  final $Res Function(LabService) _then;

/// Create a copy of LabService
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? subunitPrice = null,Object? currency = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,subunitPrice: null == subunitPrice ? _self.subunitPrice : subunitPrice // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [LabService].
extension LabServicePatterns on LabService {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LabService value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LabService() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LabService value)  $default,){
final _that = this;
switch (_that) {
case _LabService():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LabService value)?  $default,){
final _that = this;
switch (_that) {
case _LabService() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@DocumentIdField()  String id,  String name,  int subunitPrice,  String currency,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LabService() when $default != null:
return $default(_that.id,_that.name,_that.subunitPrice,_that.currency,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@DocumentIdField()  String id,  String name,  int subunitPrice,  String currency,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _LabService():
return $default(_that.id,_that.name,_that.subunitPrice,_that.currency,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@DocumentIdField()  String id,  String name,  int subunitPrice,  String currency,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _LabService() when $default != null:
return $default(_that.id,_that.name,_that.subunitPrice,_that.currency,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LabService implements LabService {
  const _LabService({@DocumentIdField() required this.id, required this.name, required this.subunitPrice, required this.currency, this.createdAt, this.updatedAt});
  factory _LabService.fromJson(Map<String, dynamic> json) => _$LabServiceFromJson(json);

@override@DocumentIdField() final  String id;
@override final  String name;
@override final  int subunitPrice;
@override final  String currency;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of LabService
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabServiceCopyWith<_LabService> get copyWith => __$LabServiceCopyWithImpl<_LabService>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LabServiceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabService&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.subunitPrice, subunitPrice) || other.subunitPrice == subunitPrice)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,subunitPrice,currency,createdAt,updatedAt);

@override
String toString() {
  return 'LabService(id: $id, name: $name, subunitPrice: $subunitPrice, currency: $currency, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$LabServiceCopyWith<$Res> implements $LabServiceCopyWith<$Res> {
  factory _$LabServiceCopyWith(_LabService value, $Res Function(_LabService) _then) = __$LabServiceCopyWithImpl;
@override @useResult
$Res call({
@DocumentIdField() String id, String name, int subunitPrice, String currency, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$LabServiceCopyWithImpl<$Res>
    implements _$LabServiceCopyWith<$Res> {
  __$LabServiceCopyWithImpl(this._self, this._then);

  final _LabService _self;
  final $Res Function(_LabService) _then;

/// Create a copy of LabService
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? subunitPrice = null,Object? currency = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_LabService(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,subunitPrice: null == subunitPrice ? _self.subunitPrice : subunitPrice // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
