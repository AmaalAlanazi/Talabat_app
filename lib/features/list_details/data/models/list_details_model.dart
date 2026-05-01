import 'package:talabat_app/features/list_details/domain/entities/list_details_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'list_details_model.freezed.dart';
part 'list_details_model.g.dart';

@freezed
abstract class ListDetailsModel with _$ListDetailsModel {
  const factory ListDetailsModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _ListDetailsModel;

  factory ListDetailsModel.fromJson(Map<String, Object?> json) => _$ListDetailsModelFromJson(json);
}



extension ListDetailsModelMapper on ListDetailsModel {
  ListDetailsEntity toEntity() {
    return ListDetailsEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
