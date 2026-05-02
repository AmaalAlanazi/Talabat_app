// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_items_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AddItemsModel {

@JsonKey(name: "id") String get id;@JsonKey(name: "name") String get name;@JsonKey(name: "description") String? get description;@JsonKey(name: "url") String? get image;
/// Create a copy of AddItemsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddItemsModelCopyWith<AddItemsModel> get copyWith => _$AddItemsModelCopyWithImpl<AddItemsModel>(this as AddItemsModel, _$identity);

  /// Serializes this AddItemsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddItemsModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.image, image) || other.image == image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,image);

@override
String toString() {
  return 'AddItemsModel(id: $id, name: $name, description: $description, image: $image)';
}


}

/// @nodoc
abstract mixin class $AddItemsModelCopyWith<$Res>  {
  factory $AddItemsModelCopyWith(AddItemsModel value, $Res Function(AddItemsModel) _then) = _$AddItemsModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "id") String id,@JsonKey(name: "name") String name,@JsonKey(name: "description") String? description,@JsonKey(name: "url") String? image
});




}
/// @nodoc
class _$AddItemsModelCopyWithImpl<$Res>
    implements $AddItemsModelCopyWith<$Res> {
  _$AddItemsModelCopyWithImpl(this._self, this._then);

  final AddItemsModel _self;
  final $Res Function(AddItemsModel) _then;

/// Create a copy of AddItemsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? image = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AddItemsModel].
extension AddItemsModelPatterns on AddItemsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddItemsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddItemsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddItemsModel value)  $default,){
final _that = this;
switch (_that) {
case _AddItemsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddItemsModel value)?  $default,){
final _that = this;
switch (_that) {
case _AddItemsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "id")  String id, @JsonKey(name: "name")  String name, @JsonKey(name: "description")  String? description, @JsonKey(name: "url")  String? image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddItemsModel() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "id")  String id, @JsonKey(name: "name")  String name, @JsonKey(name: "description")  String? description, @JsonKey(name: "url")  String? image)  $default,) {final _that = this;
switch (_that) {
case _AddItemsModel():
return $default(_that.id,_that.name,_that.description,_that.image);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "id")  String id, @JsonKey(name: "name")  String name, @JsonKey(name: "description")  String? description, @JsonKey(name: "url")  String? image)?  $default,) {final _that = this;
switch (_that) {
case _AddItemsModel() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.image);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AddItemsModel implements AddItemsModel {
  const _AddItemsModel({@JsonKey(name: "id") required this.id, @JsonKey(name: "name") required this.name, @JsonKey(name: "description") this.description, @JsonKey(name: "url") this.image});
  factory _AddItemsModel.fromJson(Map<String, dynamic> json) => _$AddItemsModelFromJson(json);

@override@JsonKey(name: "id") final  String id;
@override@JsonKey(name: "name") final  String name;
@override@JsonKey(name: "description") final  String? description;
@override@JsonKey(name: "url") final  String? image;

/// Create a copy of AddItemsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddItemsModelCopyWith<_AddItemsModel> get copyWith => __$AddItemsModelCopyWithImpl<_AddItemsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddItemsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddItemsModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.image, image) || other.image == image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,image);

@override
String toString() {
  return 'AddItemsModel(id: $id, name: $name, description: $description, image: $image)';
}


}

/// @nodoc
abstract mixin class _$AddItemsModelCopyWith<$Res> implements $AddItemsModelCopyWith<$Res> {
  factory _$AddItemsModelCopyWith(_AddItemsModel value, $Res Function(_AddItemsModel) _then) = __$AddItemsModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "id") String id,@JsonKey(name: "name") String name,@JsonKey(name: "description") String? description,@JsonKey(name: "url") String? image
});




}
/// @nodoc
class __$AddItemsModelCopyWithImpl<$Res>
    implements _$AddItemsModelCopyWith<$Res> {
  __$AddItemsModelCopyWithImpl(this._self, this._then);

  final _AddItemsModel _self;
  final $Res Function(_AddItemsModel) _then;

/// Create a copy of AddItemsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? image = freezed,}) {
  return _then(_AddItemsModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
