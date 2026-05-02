import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:talabat_app/core/common/entities/grocery_item_entity.dart';

part 'grocery_item_model.freezed.dart';

@freezed
abstract class GroceryItemModel with _$GroceryItemModel {
  const factory GroceryItemModel({
    required String id,
    required String name,
    required String quantity,
    @JsonKey(name: 'url') required String imageUrl,
    @Default('pending') String status,
  }) = _GroceryItemModel;

  factory GroceryItemModel.fromJson(Map<String, dynamic> json) {
    return GroceryItemModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      quantity: json['quantity']?.toString() ?? '',
      imageUrl: json['url']?.toString() ?? '',
      status: json['status']?.toString() ?? 'Pending',
    );
  }
}

extension GroceryListModelMapper on GroceryItemModel {
  GroceryItemEntity toEntity() {
    return GroceryItemEntity(
      id: id,
      name: name,
      quantity: quantity,
      imageUrl: imageUrl,
      status: ItemStatus.values.byName(status),
    );
  }
}
