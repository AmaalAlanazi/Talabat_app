import 'package:multiple_result/multiple_result.dart';
import 'package:talabat_app/core/common/entities/grocery_item_entity.dart';
import 'package:talabat_app/core/errors/failure.dart';
import 'package:talabat_app/features/list_details/domain/entities/list_details_entity.dart';

abstract class ListDetailsRepositoryDomain {
  Future<Result<List<GroceryItemEntity>, Failure>> getListItems(String listId);
  Future<Result<List<UserEntity>, Failure>> getAllUsers();
  Future<Result<bool, Failure>> claimList(String listId);
  Future<Result<bool, Failure>> updateItemStatus(String itemId, ItemStatus status);
  Future<Result<bool, Failure>> updateListInfo(String listId, String title, String subtitle);
  Future<Result<bool, Failure>> deleteList(String listId);
}
