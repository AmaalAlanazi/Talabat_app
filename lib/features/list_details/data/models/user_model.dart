import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:talabat_app/features/list_details/domain/entities/list_details_entity.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'name') required String name,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

extension AddItemsModelMapper on UserModel {
  UserEntity toEntity() {
    return UserEntity(id: id, name: name);
  }
}
