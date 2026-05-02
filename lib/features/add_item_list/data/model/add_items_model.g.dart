// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_items_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AddItemsModel _$AddItemsModelFromJson(Map<String, dynamic> json) =>
    _AddItemsModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      image: json['url'] as String?,
    );

Map<String, dynamic> _$AddItemsModelToJson(_AddItemsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'url': instance.image,
    };
