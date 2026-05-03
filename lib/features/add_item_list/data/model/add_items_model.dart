import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:talabat_app/features/add_item_list/domain/entities/add_items_entity.dart';

part 'add_items_model.freezed.dart';
part 'add_items_model.g.dart';

@freezed
abstract class AddItemsModel with _$AddItemsModel {
  const factory AddItemsModel({
    required String id,
    required String name,
    String? description,
    @JsonKey(name: "url") String? image,
  }) = _AddItemsModel;

  factory AddItemsModel.fromJson(Map<String, dynamic> json) =>
      _$AddItemsModelFromJson(json);
}

extension AddItemsModelMapper on AddItemsModel {
  AddItemsEntity toEntity() {
    return AddItemsEntity(
      id: id,
      name: name,
      image: image,
      description: description,
    );
  }
}
