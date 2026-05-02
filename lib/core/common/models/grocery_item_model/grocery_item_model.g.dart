// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grocery_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GroceryItemModel _$GroceryItemModelFromJson(Map<String, dynamic> json) =>
    _GroceryItemModel(
      id: json['id'] as String,
      name: json['name'] as String,
      quantity: json['quantity'] as String,
      imageUrl: json['image_url'] as String,
      status: json['status'] as String? ?? 'pending',
    );

Map<String, dynamic> _$GroceryItemModelToJson(_GroceryItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'quantity': instance.quantity,
      'image_url': instance.imageUrl,
      'status': instance.status,
    };
