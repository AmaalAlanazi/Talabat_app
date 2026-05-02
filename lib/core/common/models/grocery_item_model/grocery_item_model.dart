import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:talabat_app/core/common/entities/grocery_item_entity.dart';

part 'grocery_item_model.freezed.dart';
part 'grocery_item_model.g.dart';

@freezed
abstract class GroceryItemModel with _$GroceryItemModel {
  const factory GroceryItemModel({
    required String id,
    required String name,
    String? url,
    required String quantity,
    @JsonKey(name: 'list_id') required String listId,
    required String status,
    String? notes,
  }) = _GroceryItemModel;

  factory GroceryItemModel.fromJson(Map<String, Object?> json) =>
      _$GroceryItemModelFromJson(json);
}

extension GroceryItemMapper on GroceryItemModel {
  GroceryItemEntity toEntity() {
    return GroceryItemEntity(
      id: id,
      name: name,
      imageUrl: url ?? '',
      quantity: quantity,
      status: status,
      notes: notes,
    );
  }
}
