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

@DocumentIdField() String get id; Map<String, String> get name; List<MaterialSku> get skus; DateTime? get createdAt; DateTime? get updatedAt; String? get parentId;
/// Create a copy of Material
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaterialCopyWith<Material> get copyWith => _$MaterialCopyWithImpl<Material>(this as Material, _$identity);

  /// Serializes this Material to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Material&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.name, name)&&const DeepCollectionEquality().equals(other.skus, skus)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.parentId, parentId) || other.parentId == parentId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(name),const DeepCollectionEquality().hash(skus),createdAt,updatedAt,parentId);

@override
String toString() {
  return 'Material(id: $id, name: $name, skus: $skus, createdAt: $createdAt, updatedAt: $updatedAt, parentId: $parentId)';
}


}

/// @nodoc
abstract mixin class $MaterialCopyWith<$Res>  {
  factory $MaterialCopyWith(Material value, $Res Function(Material) _then) = _$MaterialCopyWithImpl;
@useResult
$Res call({
@DocumentIdField() String id, Map<String, String> name, List<MaterialSku> skus, DateTime? createdAt, DateTime? updatedAt, String? parentId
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? skus = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? parentId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@DocumentIdField()  String id,  Map<String, String> name,  List<MaterialSku> skus,  DateTime? createdAt,  DateTime? updatedAt,  String? parentId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Material() when $default != null:
return $default(_that.id,_that.name,_that.skus,_that.createdAt,_that.updatedAt,_that.parentId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@DocumentIdField()  String id,  Map<String, String> name,  List<MaterialSku> skus,  DateTime? createdAt,  DateTime? updatedAt,  String? parentId)  $default,) {final _that = this;
switch (_that) {
case _Material():
return $default(_that.id,_that.name,_that.skus,_that.createdAt,_that.updatedAt,_that.parentId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@DocumentIdField()  String id,  Map<String, String> name,  List<MaterialSku> skus,  DateTime? createdAt,  DateTime? updatedAt,  String? parentId)?  $default,) {final _that = this;
switch (_that) {
case _Material() when $default != null:
return $default(_that.id,_that.name,_that.skus,_that.createdAt,_that.updatedAt,_that.parentId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Material implements Material {
  const _Material({@DocumentIdField() required this.id, required final  Map<String, String> name, required final  List<MaterialSku> skus, this.createdAt, this.updatedAt, this.parentId}): _name = name,_skus = skus;
  factory _Material.fromJson(Map<String, dynamic> json) => _$MaterialFromJson(json);

@override@DocumentIdField() final  String id;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Material&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._name, _name)&&const DeepCollectionEquality().equals(other._skus, _skus)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.parentId, parentId) || other.parentId == parentId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_name),const DeepCollectionEquality().hash(_skus),createdAt,updatedAt,parentId);

@override
String toString() {
  return 'Material(id: $id, name: $name, skus: $skus, createdAt: $createdAt, updatedAt: $updatedAt, parentId: $parentId)';
}


}

/// @nodoc
abstract mixin class _$MaterialCopyWith<$Res> implements $MaterialCopyWith<$Res> {
  factory _$MaterialCopyWith(_Material value, $Res Function(_Material) _then) = __$MaterialCopyWithImpl;
@override @useResult
$Res call({
@DocumentIdField() String id, Map<String, String> name, List<MaterialSku> skus, DateTime? createdAt, DateTime? updatedAt, String? parentId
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? skus = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? parentId = freezed,}) {
  return _then(_Material(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self._name : name // ignore: cast_nullable_to_non_nullable
as Map<String, String>,skus: null == skus ? _self._skus : skus // ignore: cast_nullable_to_non_nullable
as List<MaterialSku>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MaterialOrder {

 String get itemId; Map<String, String> get itemName; String get skuId; Map<String, String> get skuName; int get quantity;
/// Create a copy of MaterialOrder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaterialOrderCopyWith<MaterialOrder> get copyWith => _$MaterialOrderCopyWithImpl<MaterialOrder>(this as MaterialOrder, _$identity);

  /// Serializes this MaterialOrder to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaterialOrder&&(identical(other.itemId, itemId) || other.itemId == itemId)&&const DeepCollectionEquality().equals(other.itemName, itemName)&&(identical(other.skuId, skuId) || other.skuId == skuId)&&const DeepCollectionEquality().equals(other.skuName, skuName)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemId,const DeepCollectionEquality().hash(itemName),skuId,const DeepCollectionEquality().hash(skuName),quantity);

@override
String toString() {
  return 'MaterialOrder(itemId: $itemId, itemName: $itemName, skuId: $skuId, skuName: $skuName, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $MaterialOrderCopyWith<$Res>  {
  factory $MaterialOrderCopyWith(MaterialOrder value, $Res Function(MaterialOrder) _then) = _$MaterialOrderCopyWithImpl;
@useResult
$Res call({
 String itemId, Map<String, String> itemName, String skuId, Map<String, String> skuName, int quantity
});




}
/// @nodoc
class _$MaterialOrderCopyWithImpl<$Res>
    implements $MaterialOrderCopyWith<$Res> {
  _$MaterialOrderCopyWithImpl(this._self, this._then);

  final MaterialOrder _self;
  final $Res Function(MaterialOrder) _then;

/// Create a copy of MaterialOrder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? itemName = null,Object? skuId = null,Object? skuName = null,Object? quantity = null,}) {
  return _then(_self.copyWith(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as Map<String, String>,skuId: null == skuId ? _self.skuId : skuId // ignore: cast_nullable_to_non_nullable
as String,skuName: null == skuName ? _self.skuName : skuName // ignore: cast_nullable_to_non_nullable
as Map<String, String>,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MaterialOrder].
extension MaterialOrderPatterns on MaterialOrder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaterialOrder value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaterialOrder() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaterialOrder value)  $default,){
final _that = this;
switch (_that) {
case _MaterialOrder():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaterialOrder value)?  $default,){
final _that = this;
switch (_that) {
case _MaterialOrder() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  Map<String, String> itemName,  String skuId,  Map<String, String> skuName,  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaterialOrder() when $default != null:
return $default(_that.itemId,_that.itemName,_that.skuId,_that.skuName,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  Map<String, String> itemName,  String skuId,  Map<String, String> skuName,  int quantity)  $default,) {final _that = this;
switch (_that) {
case _MaterialOrder():
return $default(_that.itemId,_that.itemName,_that.skuId,_that.skuName,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  Map<String, String> itemName,  String skuId,  Map<String, String> skuName,  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _MaterialOrder() when $default != null:
return $default(_that.itemId,_that.itemName,_that.skuId,_that.skuName,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaterialOrder implements MaterialOrder {
  const _MaterialOrder({required this.itemId, required final  Map<String, String> itemName, required this.skuId, required final  Map<String, String> skuName, required this.quantity}): _itemName = itemName,_skuName = skuName;
  factory _MaterialOrder.fromJson(Map<String, dynamic> json) => _$MaterialOrderFromJson(json);

@override final  String itemId;
 final  Map<String, String> _itemName;
@override Map<String, String> get itemName {
  if (_itemName is EqualUnmodifiableMapView) return _itemName;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_itemName);
}

@override final  String skuId;
 final  Map<String, String> _skuName;
@override Map<String, String> get skuName {
  if (_skuName is EqualUnmodifiableMapView) return _skuName;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_skuName);
}

@override final  int quantity;

/// Create a copy of MaterialOrder
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaterialOrderCopyWith<_MaterialOrder> get copyWith => __$MaterialOrderCopyWithImpl<_MaterialOrder>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaterialOrderToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaterialOrder&&(identical(other.itemId, itemId) || other.itemId == itemId)&&const DeepCollectionEquality().equals(other._itemName, _itemName)&&(identical(other.skuId, skuId) || other.skuId == skuId)&&const DeepCollectionEquality().equals(other._skuName, _skuName)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemId,const DeepCollectionEquality().hash(_itemName),skuId,const DeepCollectionEquality().hash(_skuName),quantity);

@override
String toString() {
  return 'MaterialOrder(itemId: $itemId, itemName: $itemName, skuId: $skuId, skuName: $skuName, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$MaterialOrderCopyWith<$Res> implements $MaterialOrderCopyWith<$Res> {
  factory _$MaterialOrderCopyWith(_MaterialOrder value, $Res Function(_MaterialOrder) _then) = __$MaterialOrderCopyWithImpl;
@override @useResult
$Res call({
 String itemId, Map<String, String> itemName, String skuId, Map<String, String> skuName, int quantity
});




}
/// @nodoc
class __$MaterialOrderCopyWithImpl<$Res>
    implements _$MaterialOrderCopyWith<$Res> {
  __$MaterialOrderCopyWithImpl(this._self, this._then);

  final _MaterialOrder _self;
  final $Res Function(_MaterialOrder) _then;

/// Create a copy of MaterialOrder
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? itemName = null,Object? skuId = null,Object? skuName = null,Object? quantity = null,}) {
  return _then(_MaterialOrder(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self._itemName : itemName // ignore: cast_nullable_to_non_nullable
as Map<String, String>,skuId: null == skuId ? _self.skuId : skuId // ignore: cast_nullable_to_non_nullable
as String,skuName: null == skuName ? _self._skuName : skuName // ignore: cast_nullable_to_non_nullable
as Map<String, String>,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MaterialTree {

 Material get item; List<MaterialTree> get children;
/// Create a copy of MaterialTree
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaterialTreeCopyWith<MaterialTree> get copyWith => _$MaterialTreeCopyWithImpl<MaterialTree>(this as MaterialTree, _$identity);

  /// Serializes this MaterialTree to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaterialTree&&(identical(other.item, item) || other.item == item)&&const DeepCollectionEquality().equals(other.children, children));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,item,const DeepCollectionEquality().hash(children));

@override
String toString() {
  return 'MaterialTree(item: $item, children: $children)';
}


}

/// @nodoc
abstract mixin class $MaterialTreeCopyWith<$Res>  {
  factory $MaterialTreeCopyWith(MaterialTree value, $Res Function(MaterialTree) _then) = _$MaterialTreeCopyWithImpl;
@useResult
$Res call({
 Material item, List<MaterialTree> children
});


$MaterialCopyWith<$Res> get item;

}
/// @nodoc
class _$MaterialTreeCopyWithImpl<$Res>
    implements $MaterialTreeCopyWith<$Res> {
  _$MaterialTreeCopyWithImpl(this._self, this._then);

  final MaterialTree _self;
  final $Res Function(MaterialTree) _then;

/// Create a copy of MaterialTree
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? children = null,}) {
  return _then(_self.copyWith(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as Material,children: null == children ? _self.children : children // ignore: cast_nullable_to_non_nullable
as List<MaterialTree>,
  ));
}
/// Create a copy of MaterialTree
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MaterialCopyWith<$Res> get item {
  
  return $MaterialCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// Adds pattern-matching-related methods to [MaterialTree].
extension MaterialTreePatterns on MaterialTree {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaterialTree value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaterialTree() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaterialTree value)  $default,){
final _that = this;
switch (_that) {
case _MaterialTree():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaterialTree value)?  $default,){
final _that = this;
switch (_that) {
case _MaterialTree() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Material item,  List<MaterialTree> children)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaterialTree() when $default != null:
return $default(_that.item,_that.children);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Material item,  List<MaterialTree> children)  $default,) {final _that = this;
switch (_that) {
case _MaterialTree():
return $default(_that.item,_that.children);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Material item,  List<MaterialTree> children)?  $default,) {final _that = this;
switch (_that) {
case _MaterialTree() when $default != null:
return $default(_that.item,_that.children);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaterialTree implements MaterialTree {
  const _MaterialTree({required this.item, required final  List<MaterialTree> children}): _children = children;
  factory _MaterialTree.fromJson(Map<String, dynamic> json) => _$MaterialTreeFromJson(json);

@override final  Material item;
 final  List<MaterialTree> _children;
@override List<MaterialTree> get children {
  if (_children is EqualUnmodifiableListView) return _children;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_children);
}


/// Create a copy of MaterialTree
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaterialTreeCopyWith<_MaterialTree> get copyWith => __$MaterialTreeCopyWithImpl<_MaterialTree>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaterialTreeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaterialTree&&(identical(other.item, item) || other.item == item)&&const DeepCollectionEquality().equals(other._children, _children));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,item,const DeepCollectionEquality().hash(_children));

@override
String toString() {
  return 'MaterialTree(item: $item, children: $children)';
}


}

/// @nodoc
abstract mixin class _$MaterialTreeCopyWith<$Res> implements $MaterialTreeCopyWith<$Res> {
  factory _$MaterialTreeCopyWith(_MaterialTree value, $Res Function(_MaterialTree) _then) = __$MaterialTreeCopyWithImpl;
@override @useResult
$Res call({
 Material item, List<MaterialTree> children
});


@override $MaterialCopyWith<$Res> get item;

}
/// @nodoc
class __$MaterialTreeCopyWithImpl<$Res>
    implements _$MaterialTreeCopyWith<$Res> {
  __$MaterialTreeCopyWithImpl(this._self, this._then);

  final _MaterialTree _self;
  final $Res Function(_MaterialTree) _then;

/// Create a copy of MaterialTree
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? children = null,}) {
  return _then(_MaterialTree(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as Material,children: null == children ? _self._children : children // ignore: cast_nullable_to_non_nullable
as List<MaterialTree>,
  ));
}

/// Create a copy of MaterialTree
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MaterialCopyWith<$Res> get item {
  
  return $MaterialCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

// dart format on
