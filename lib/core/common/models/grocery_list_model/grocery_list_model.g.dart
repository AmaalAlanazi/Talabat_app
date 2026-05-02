// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grocery_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GroceryListModel _$GroceryListModelFromJson(Map<String, dynamic> json) =>
    _GroceryListModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      coverImageUrl: json['coverImageUrl'] as String?,
      createdAt: json['createdAt'] as String,
      claimedBy: json['claimedBy'] as String?,
      createdBy: json['createdBy'] as String?,
      isClaimed: json['isClaimed'] as bool?,
      itemsCount: (json['itemsCount'] as num?)?.toInt(),
      claimedUserName: json['claimedUserName'] as String?,
    );

Map<String, dynamic> _$GroceryListModelToJson(_GroceryListModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'coverImageUrl': instance.coverImageUrl,
      'createdAt': instance.createdAt,
      'claimedBy': instance.claimedBy,
      'createdBy': instance.createdBy,
      'isClaimed': instance.isClaimed,
      'itemsCount': instance.itemsCount,
      'claimedUserName': instance.claimedUserName,
    };
