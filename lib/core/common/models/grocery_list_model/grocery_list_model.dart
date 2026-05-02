import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:talabat_app/core/common/entities/grocery_list_entity.dart';

part 'grocery_list_model.freezed.dart';
part 'grocery_list_model.g.dart';

@freezed
abstract class GroceryListModel with _$GroceryListModel {
  const factory GroceryListModel({
    required String id,
    required String title,
    String? description,
    String? coverImageUrl,
    required String createdAt,
    String? claimedBy,
    String? createdBy,
    bool? isClaimed,
    int? itemsCount,
    String? claimedUserName,
  }) = _GroceryListModel;

  factory GroceryListModel.fromJson(Map<String, Object?> json) =>
      _$GroceryListModelFromJson(json);
}

extension GroceryListModelMapper on GroceryListModel {
  GroceryListEntity toEntity() {
    return GroceryListEntity(
      id: id,
      imageUrl: coverImageUrl ?? '',
      title: title,
      subtitle: description ?? '',
      itemsCount: itemsCount ?? 0,
      date: DateTime.parse(createdAt),
      isClaimed: isClaimed ?? false,
      claimedBy: claimedUserName,
      createdBy: createdBy
    );
  }
}
