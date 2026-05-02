// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grocery_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GroceryItemModel _$GroceryItemModelFromJson(Map<String, dynamic> json) =>
    _GroceryItemModel(
      id: json['id'] as String,
      name: json['name'] as String,
      url: json['url'] as String?,
      quantity: json['quantity'] as String,
      listId: json['list_id'] as String,
      status: json['status'] as String,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$GroceryItemModelToJson(_GroceryItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'url': instance.url,
      'quantity': instance.quantity,
      'list_id': instance.listId,
      'status': instance.status,
      'notes': instance.notes,
    };
