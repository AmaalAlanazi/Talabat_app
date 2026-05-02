import 'package:multiple_result/multiple_result.dart';
import 'package:talabat_app/core/errors/failure.dart';

import 'package:talabat_app/features/add_item_list/domain/entities/add_items_entity.dart';
import 'package:talabat_app/features/add_item_list/domain/entities/item_insert.dart';

abstract class AddItemsRepositoryDomain {
  Future<Result<AddItemsEntity, Failure>> insert({
    required String? name,
    required String? description,
    required String? imagePath,
    required List<ItemInsert> items,
  });

}
