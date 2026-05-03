
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:talabat_app/core/errors/failure.dart';
import 'package:talabat_app/features/add_item_list/domain/entities/add_items_entity.dart';
import 'package:talabat_app/features/add_item_list/domain/entities/item_insert.dart';
import 'package:talabat_app/features/add_item_list/domain/repositories/add_item_list_repository_domain.dart';

@lazySingleton
class AddItemsUseCase {
  final AddItemsRepositoryDomain _repository;

  AddItemsUseCase(this._repository);

  Future<Result<AddItemsEntity, Failure>> insert({
    required String? name,
    required String? description,
    required String? imagePath,
    required List<ItemInsert> items,
  }) {
    return _repository.insert(
      name: name,
      description: description,
      imagePath: imagePath,
      items: items,
    );

  }
}
