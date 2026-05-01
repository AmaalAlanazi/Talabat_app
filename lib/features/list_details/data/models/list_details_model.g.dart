// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListDetailsModel _$ListDetailsModelFromJson(Map<String, dynamic> json) =>
    _ListDetailsModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$ListDetailsModelToJson(_ListDetailsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
    };
