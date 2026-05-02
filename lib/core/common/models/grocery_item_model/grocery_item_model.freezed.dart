// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'grocery_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GroceryItemModel {

 String get id; String get name; String get quantity;@JsonKey(name: 'image_url') String get imageUrl; String get status;
/// Create a copy of GroceryItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroceryItemModelCopyWith<GroceryItemModel> get copyWith => _$GroceryItemModelCopyWithImpl<GroceryItemModel>(this as GroceryItemModel, _$identity);

  /// Serializes this GroceryItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroceryItemModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,quantity,imageUrl,status);

@override
String toString() {
  return 'GroceryItemModel(id: $id, name: $name, quantity: $quantity, imageUrl: $imageUrl, status: $status)';
}


}

/// @nodoc
abstract mixin class $GroceryItemModelCopyWith<$Res>  {
  factory $GroceryItemModelCopyWith(GroceryItemModel value, $Res Function(GroceryItemModel) _then) = _$GroceryItemModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String quantity,@JsonKey(name: 'image_url') String imageUrl, String status
});




}
/// @nodoc
class _$GroceryItemModelCopyWithImpl<$Res>
    implements $GroceryItemModelCopyWith<$Res> {
  _$GroceryItemModelCopyWithImpl(this._self, this._then);

  final GroceryItemModel _self;
  final $Res Function(GroceryItemModel) _then;

/// Create a copy of GroceryItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? imageUrl = null,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GroceryItemModel].
extension GroceryItemModelPatterns on GroceryItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroceryItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroceryItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroceryItemModel value)  $default,){
final _that = this;
switch (_that) {
case _GroceryItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroceryItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _GroceryItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String quantity, @JsonKey(name: 'image_url')  String imageUrl,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroceryItemModel() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.imageUrl,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String quantity, @JsonKey(name: 'image_url')  String imageUrl,  String status)  $default,) {final _that = this;
switch (_that) {
case _GroceryItemModel():
return $default(_that.id,_that.name,_that.quantity,_that.imageUrl,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String quantity, @JsonKey(name: 'image_url')  String imageUrl,  String status)?  $default,) {final _that = this;
switch (_that) {
case _GroceryItemModel() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.imageUrl,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GroceryItemModel extends GroceryItemModel {
  const _GroceryItemModel({required this.id, required this.name, required this.quantity, @JsonKey(name: 'image_url') required this.imageUrl, this.status = 'pending'}): super._();
  factory _GroceryItemModel.fromJson(Map<String, dynamic> json) => _$GroceryItemModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String quantity;
@override@JsonKey(name: 'image_url') final  String imageUrl;
@override@JsonKey() final  String status;

/// Create a copy of GroceryItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroceryItemModelCopyWith<_GroceryItemModel> get copyWith => __$GroceryItemModelCopyWithImpl<_GroceryItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GroceryItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroceryItemModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,quantity,imageUrl,status);

@override
String toString() {
  return 'GroceryItemModel(id: $id, name: $name, quantity: $quantity, imageUrl: $imageUrl, status: $status)';
}


}

/// @nodoc
abstract mixin class _$GroceryItemModelCopyWith<$Res> implements $GroceryItemModelCopyWith<$Res> {
  factory _$GroceryItemModelCopyWith(_GroceryItemModel value, $Res Function(_GroceryItemModel) _then) = __$GroceryItemModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String quantity,@JsonKey(name: 'image_url') String imageUrl, String status
});




}
/// @nodoc
class __$GroceryItemModelCopyWithImpl<$Res>
    implements _$GroceryItemModelCopyWith<$Res> {
  __$GroceryItemModelCopyWithImpl(this._self, this._then);

  final _GroceryItemModel _self;
  final $Res Function(_GroceryItemModel) _then;

/// Create a copy of GroceryItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? imageUrl = null,Object? status = null,}) {
  return _then(_GroceryItemModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
