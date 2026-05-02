
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:talabat_app/core/errors/failure.dart';
import 'package:talabat_app/core/errors/network_exceptions.dart';
import 'package:talabat_app/features/add_item_list/data/datasources/add_item_list_remote_data_source.dart';
import 'package:talabat_app/features/add_item_list/data/model/add_items_model.dart';
import 'package:talabat_app/features/add_item_list/domain/entities/add_items_entity.dart';
import 'package:talabat_app/features/add_item_list/domain/entities/item_insert.dart';
import 'package:talabat_app/features/add_item_list/domain/repositories/add_item_list_repository_domain.dart';

@LazySingleton(as: AddItemsRepositoryDomain)
class AddItemsRepositoryData implements AddItemsRepositoryDomain {
  final BaseAddItemsRemoteDataSource remote;

  AddItemsRepositoryData(this.remote);

  @override
  Future<Result<AddItemsEntity, Failure>> insert({
    required String? name,
    required String? description,
    required String? imagePath,
    required List<ItemInsert> items,
  }) async {
    try {
      final result = await remote.insert(
        name: name,
        description: description,
        imagePath: imagePath,
        items: items,
      );

      return Success(result.toEntity());
    } catch (e) {
      return Error(FailureExceptions.getException(e));

    }
  }
}
