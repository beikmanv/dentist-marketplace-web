// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'material.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MaterialSku {

 String get skuId; Map<String, String> get name;
/// Create a copy of MaterialSku
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaterialSkuCopyWith<MaterialSku> get copyWith => _$MaterialSkuCopyWithImpl<MaterialSku>(this as MaterialSku, _$identity);

  /// Serializes this MaterialSku to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaterialSku&&(identical(other.skuId, skuId) || other.skuId == skuId)&&const DeepCollectionEquality().equals(other.name, name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,skuId,const DeepCollectionEquality().hash(name));

@override
String toString() {
  return 'MaterialSku(skuId: $skuId, name: $name)';
}


}

/// @nodoc
abstract mixin class $MaterialSkuCopyWith<$Res>  {
  factory $MaterialSkuCopyWith(MaterialSku value, $Res Function(MaterialSku) _then) = _$MaterialSkuCopyWithImpl;
@useResult
$Res call({
 String skuId, Map<String, String> name
});




}
/// @nodoc
class _$MaterialSkuCopyWithImpl<$Res>
    implements $MaterialSkuCopyWith<$Res> {
  _$MaterialSkuCopyWithImpl(this._self, this._then);

  final MaterialSku _self;
  final $Res Function(MaterialSku) _then;

/// Create a copy of MaterialSku
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? skuId = null,Object? name = null,}) {
  return _then(_self.copyWith(
skuId: null == skuId ? _self.skuId : skuId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MaterialSku].
extension MaterialSkuPatterns on MaterialSku {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaterialSku value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaterialSku() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaterialSku value)  $default,){
final _that = this;
switch (_that) {
case _MaterialSku():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaterialSku value)?  $default,){
final _that = this;
switch (_that) {
case _MaterialSku() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String skuId,  Map<String, String> name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaterialSku() when $default != null:
return $default(_that.skuId,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String skuId,  Map<String, String> name)  $default,) {final _that = this;
switch (_that) {
case _MaterialSku():
return $default(_that.skuId,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String skuId,  Map<String, String> name)?  $default,) {final _that = this;
switch (_that) {
case _MaterialSku() when $default != null:
return $default(_that.skuId,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaterialSku implements MaterialSku {
  const _MaterialSku({required this.skuId, required final  Map<String, String> name}): _name = name;
  factory _MaterialSku.fromJson(Map<String, dynamic> json) => _$MaterialSkuFromJson(json);

@override final  String skuId;
 final  Map<String, String> _name;
@override Map<String, String> get name {
  if (_name is EqualUnmodifiableMapView) return _name;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_name);
}


/// Create a copy of MaterialSku
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaterialSkuCopyWith<_MaterialSku> get copyWith => __$MaterialSkuCopyWithImpl<_MaterialSku>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaterialSkuToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaterialSku&&(identical(other.skuId, skuId) || other.skuId == skuId)&&const DeepCollectionEquality().equals(other._name, _name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,skuId,const DeepCollectionEquality().hash(_name));

@override
String toString() {
  return 'MaterialSku(skuId: $skuId, name: $name)';
}


}

/// @nodoc
abstract mixin class _$MaterialSkuCopyWith<$Res> implements $MaterialSkuCopyWith<$Res> {
  factory _$MaterialSkuCopyWith(_MaterialSku value, $Res Function(_MaterialSku) _then) = __$MaterialSkuCopyWithImpl;
@override @useResult
$Res call({
 String skuId, Map<String, String> name
});




}
/// @nodoc
class __$MaterialSkuCopyWithImpl<$Res>
    implements _$MaterialSkuCopyWith<$Res> {
  __$MaterialSkuCopyWithImpl(this._self, this._then);

  final _MaterialSku _self;
  final $Res Function(_MaterialSku) _then;

/// Create a copy of MaterialSku
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? skuId = null,Object? name = null,}) {
  return _then(_MaterialSku(
skuId: null == skuId ? _self.skuId : skuId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self._name : name // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}


/// @nodoc
mixin _$Material {

 String get id; String get itemId; Map<String, String> get name; List<MaterialSku> get skus; DateTime? get createdAt; DateTime? get updatedAt; String? get parentId;
/// Create a copy of Material
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaterialCopyWith<Material> get copyWith => _$MaterialCopyWithImpl<Material>(this as Material, _$identity);

  /// Serializes this Material to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Material&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&const DeepCollectionEquality().equals(other.name, name)&&const DeepCollectionEquality().equals(other.skus, skus)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.parentId, parentId) || other.parentId == parentId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,itemId,const DeepCollectionEquality().hash(name),const DeepCollectionEquality().hash(skus),createdAt,updatedAt,parentId);

@override
String toString() {
  return 'Material(id: $id, itemId: $itemId, name: $name, skus: $skus, createdAt: $createdAt, updatedAt: $updatedAt, parentId: $parentId)';
}


}

/// @nodoc
abstract mixin class $MaterialCopyWith<$Res>  {
  factory $MaterialCopyWith(Material value, $Res Function(Material) _then) = _$MaterialCopyWithImpl;
@useResult
$Res call({
 String id, String itemId, Map<String, String> name, List<MaterialSku> skus, DateTime? createdAt, DateTime? updatedAt, String? parentId
});




}
/// @nodoc
class _$MaterialCopyWithImpl<$Res>
    implements $MaterialCopyWith<$Res> {
  _$MaterialCopyWithImpl(this._self, this._then);

  final Material _self;
  final $Res Function(Material) _then;

/// Create a copy of Material
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = null,Object? name = null,Object? skus = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? parentId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as Map<String, String>,skus: null == skus ? _self.skus : skus // ignore: cast_nullable_to_non_nullable
as List<MaterialSku>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Material].
extension MaterialPatterns on Material {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Material value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Material() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Material value)  $default,){
final _that = this;
switch (_that) {
case _Material():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Material value)?  $default,){
final _that = this;
switch (_that) {
case _Material() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String itemId,  Map<String, String> name,  List<MaterialSku> skus,  DateTime? createdAt,  DateTime? updatedAt,  String? parentId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Material() when $default != null:
return $default(_that.id,_that.itemId,_that.name,_that.skus,_that.createdAt,_that.updatedAt,_that.parentId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String itemId,  Map<String, String> name,  List<MaterialSku> skus,  DateTime? createdAt,  DateTime? updatedAt,  String? parentId)  $default,) {final _that = this;
switch (_that) {
case _Material():
return $default(_that.id,_that.itemId,_that.name,_that.skus,_that.createdAt,_that.updatedAt,_that.parentId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String itemId,  Map<String, String> name,  List<MaterialSku> skus,  DateTime? createdAt,  DateTime? updatedAt,  String? parentId)?  $default,) {final _that = this;
switch (_that) {
case _Material() when $default != null:
return $default(_that.id,_that.itemId,_that.name,_that.skus,_that.createdAt,_that.updatedAt,_that.parentId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Material implements Material {
  const _Material({required this.id, required this.itemId, required final  Map<String, String> name, required final  List<MaterialSku> skus, this.createdAt, this.updatedAt, this.parentId}): _name = name,_skus = skus;
  factory _Material.fromJson(Map<String, dynamic> json) => _$MaterialFromJson(json);

@override final  String id;
@override final  String itemId;
 final  Map<String, String> _name;
@override Map<String, String> get name {
  if (_name is EqualUnmodifiableMapView) return _name;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_name);
}

 final  List<MaterialSku> _skus;
@override List<MaterialSku> get skus {
  if (_skus is EqualUnmodifiableListView) return _skus;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skus);
}

@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;
@override final  String? parentId;

/// Create a copy of Material
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaterialCopyWith<_Material> get copyWith => __$MaterialCopyWithImpl<_Material>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaterialToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Material&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&const DeepCollectionEquality().equals(other._name, _name)&&const DeepCollectionEquality().equals(other._skus, _skus)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.parentId, parentId) || other.parentId == parentId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,itemId,const DeepCollectionEquality().hash(_name),const DeepCollectionEquality().hash(_skus),createdAt,updatedAt,parentId);

@override
String toString() {
  return 'Material(id: $id, itemId: $itemId, name: $name, skus: $skus, createdAt: $createdAt, updatedAt: $updatedAt, parentId: $parentId)';
}


}

/// @nodoc
abstract mixin class _$MaterialCopyWith<$Res> implements $MaterialCopyWith<$Res> {
  factory _$MaterialCopyWith(_Material value, $Res Function(_Material) _then) = __$MaterialCopyWithImpl;
@override @useResult
$Res call({
 String id, String itemId, Map<String, String> name, List<MaterialSku> skus, DateTime? createdAt, DateTime? updatedAt, String? parentId
});




}
/// @nodoc
class __$MaterialCopyWithImpl<$Res>
    implements _$MaterialCopyWith<$Res> {
  __$MaterialCopyWithImpl(this._self, this._then);

  final _Material _self;
  final $Res Function(_Material) _then;

/// Create a copy of Material
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = null,Object? name = null,Object? skus = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? parentId = freezed,}) {
  return _then(_Material(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self._name : name // ignore: cast_nullable_to_non_nullable
as Map<String, String>,skus: null == skus ? _self._skus : skus // ignore: cast_nullable_to_non_nullable
as List<MaterialSku>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
