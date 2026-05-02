import 'package:multiple_result/multiple_result.dart';
import 'package:talabat_app/core/common/entities/grocery_item_entity.dart';
import 'package:talabat_app/core/errors/failure.dart';

abstract class ListDetailsRepositoryDomain {
  Future<Result<List<GroceryItemEntity>, Failure>> getListItems(String listId);
}
