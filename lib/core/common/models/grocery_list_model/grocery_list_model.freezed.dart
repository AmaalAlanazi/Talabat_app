// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'grocery_list_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GroceryListModel {

 String get id; String get title; String? get description; String? get coverImageUrl; String get createdAt; String? get claimedBy; String? get createdBy; bool? get isClaimed; int? get itemsCount; String? get claimedUserName;
/// Create a copy of GroceryListModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroceryListModelCopyWith<GroceryListModel> get copyWith => _$GroceryListModelCopyWithImpl<GroceryListModel>(this as GroceryListModel, _$identity);

  /// Serializes this GroceryListModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroceryListModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.claimedBy, claimedBy) || other.claimedBy == claimedBy)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.isClaimed, isClaimed) || other.isClaimed == isClaimed)&&(identical(other.itemsCount, itemsCount) || other.itemsCount == itemsCount)&&(identical(other.claimedUserName, claimedUserName) || other.claimedUserName == claimedUserName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,coverImageUrl,createdAt,claimedBy,createdBy,isClaimed,itemsCount,claimedUserName);

@override
String toString() {
  return 'GroceryListModel(id: $id, title: $title, description: $description, coverImageUrl: $coverImageUrl, createdAt: $createdAt, claimedBy: $claimedBy, createdBy: $createdBy, isClaimed: $isClaimed, itemsCount: $itemsCount, claimedUserName: $claimedUserName)';
}


}

/// @nodoc
abstract mixin class $GroceryListModelCopyWith<$Res>  {
  factory $GroceryListModelCopyWith(GroceryListModel value, $Res Function(GroceryListModel) _then) = _$GroceryListModelCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? description, String? coverImageUrl, String createdAt, String? claimedBy, String? createdBy, bool? isClaimed, int? itemsCount, String? claimedUserName
});




}
/// @nodoc
class _$GroceryListModelCopyWithImpl<$Res>
    implements $GroceryListModelCopyWith<$Res> {
  _$GroceryListModelCopyWithImpl(this._self, this._then);

  final GroceryListModel _self;
  final $Res Function(GroceryListModel) _then;

/// Create a copy of GroceryListModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? coverImageUrl = freezed,Object? createdAt = null,Object? claimedBy = freezed,Object? createdBy = freezed,Object? isClaimed = freezed,Object? itemsCount = freezed,Object? claimedUserName = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,claimedBy: freezed == claimedBy ? _self.claimedBy : claimedBy // ignore: cast_nullable_to_non_nullable
as String?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,isClaimed: freezed == isClaimed ? _self.isClaimed : isClaimed // ignore: cast_nullable_to_non_nullable
as bool?,itemsCount: freezed == itemsCount ? _self.itemsCount : itemsCount // ignore: cast_nullable_to_non_nullable
as int?,claimedUserName: freezed == claimedUserName ? _self.claimedUserName : claimedUserName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GroceryListModel].
extension GroceryListModelPatterns on GroceryListModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroceryListModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroceryListModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroceryListModel value)  $default,){
final _that = this;
switch (_that) {
case _GroceryListModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroceryListModel value)?  $default,){
final _that = this;
switch (_that) {
case _GroceryListModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? description,  String? coverImageUrl,  String createdAt,  String? claimedBy,  String? createdBy,  bool? isClaimed,  int? itemsCount,  String? claimedUserName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroceryListModel() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.coverImageUrl,_that.createdAt,_that.claimedBy,_that.createdBy,_that.isClaimed,_that.itemsCount,_that.claimedUserName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? description,  String? coverImageUrl,  String createdAt,  String? claimedBy,  String? createdBy,  bool? isClaimed,  int? itemsCount,  String? claimedUserName)  $default,) {final _that = this;
switch (_that) {
case _GroceryListModel():
return $default(_that.id,_that.title,_that.description,_that.coverImageUrl,_that.createdAt,_that.claimedBy,_that.createdBy,_that.isClaimed,_that.itemsCount,_that.claimedUserName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? description,  String? coverImageUrl,  String createdAt,  String? claimedBy,  String? createdBy,  bool? isClaimed,  int? itemsCount,  String? claimedUserName)?  $default,) {final _that = this;
switch (_that) {
case _GroceryListModel() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.coverImageUrl,_that.createdAt,_that.claimedBy,_that.createdBy,_that.isClaimed,_that.itemsCount,_that.claimedUserName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GroceryListModel implements GroceryListModel {
  const _GroceryListModel({required this.id, required this.title, this.description, this.coverImageUrl, required this.createdAt, this.claimedBy, this.createdBy, this.isClaimed, this.itemsCount, this.claimedUserName});
  factory _GroceryListModel.fromJson(Map<String, dynamic> json) => _$GroceryListModelFromJson(json);

@override final  String id;
@override final  String title;
@override final  String? description;
@override final  String? coverImageUrl;
@override final  String createdAt;
@override final  String? claimedBy;
@override final  String? createdBy;
@override final  bool? isClaimed;
@override final  int? itemsCount;
@override final  String? claimedUserName;

/// Create a copy of GroceryListModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroceryListModelCopyWith<_GroceryListModel> get copyWith => __$GroceryListModelCopyWithImpl<_GroceryListModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GroceryListModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroceryListModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.claimedBy, claimedBy) || other.claimedBy == claimedBy)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.isClaimed, isClaimed) || other.isClaimed == isClaimed)&&(identical(other.itemsCount, itemsCount) || other.itemsCount == itemsCount)&&(identical(other.claimedUserName, claimedUserName) || other.claimedUserName == claimedUserName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,coverImageUrl,createdAt,claimedBy,createdBy,isClaimed,itemsCount,claimedUserName);

@override
String toString() {
  return 'GroceryListModel(id: $id, title: $title, description: $description, coverImageUrl: $coverImageUrl, createdAt: $createdAt, claimedBy: $claimedBy, createdBy: $createdBy, isClaimed: $isClaimed, itemsCount: $itemsCount, claimedUserName: $claimedUserName)';
}


}

/// @nodoc
abstract mixin class _$GroceryListModelCopyWith<$Res> implements $GroceryListModelCopyWith<$Res> {
  factory _$GroceryListModelCopyWith(_GroceryListModel value, $Res Function(_GroceryListModel) _then) = __$GroceryListModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? description, String? coverImageUrl, String createdAt, String? claimedBy, String? createdBy, bool? isClaimed, int? itemsCount, String? claimedUserName
});




}
/// @nodoc
class __$GroceryListModelCopyWithImpl<$Res>
    implements _$GroceryListModelCopyWith<$Res> {
  __$GroceryListModelCopyWithImpl(this._self, this._then);

  final _GroceryListModel _self;
  final $Res Function(_GroceryListModel) _then;

/// Create a copy of GroceryListModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = freezed,Object? coverImageUrl = freezed,Object? createdAt = null,Object? claimedBy = freezed,Object? createdBy = freezed,Object? isClaimed = freezed,Object? itemsCount = freezed,Object? claimedUserName = freezed,}) {
  return _then(_GroceryListModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,claimedBy: freezed == claimedBy ? _self.claimedBy : claimedBy // ignore: cast_nullable_to_non_nullable
as String?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,isClaimed: freezed == isClaimed ? _self.isClaimed : isClaimed // ignore: cast_nullable_to_non_nullable
as bool?,itemsCount: freezed == itemsCount ? _self.itemsCount : itemsCount // ignore: cast_nullable_to_non_nullable
as int?,claimedUserName: freezed == claimedUserName ? _self.claimedUserName : claimedUserName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
