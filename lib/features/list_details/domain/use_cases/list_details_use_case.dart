import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:talabat_app/core/common/entities/grocery_item_entity.dart';
import 'package:talabat_app/core/errors/failure.dart';
import 'package:talabat_app/features/list_details/domain/entities/list_details_entity.dart';
import 'package:talabat_app/features/list_details/domain/repositories/list_details_repository_domain.dart';

@lazySingleton
class ListDetailsUseCase {
  final ListDetailsRepositoryDomain _repositoryData;

  ListDetailsUseCase(this._repositoryData);

  Future<Result<List<GroceryItemEntity>, Failure>> execute(
    String listId,
  ) async {
    return _repositoryData.getListItems(listId);
  }

  Future<Result<List<UserEntity>, Failure>> getAllUsers() async {
    return _repositoryData.getAllUsers();
  }

  Future<Result<bool, Failure>> claimList(String listId) async {
    return _repositoryData.claimList(listId);
  }

  Future<Result<bool, Failure>> updateItemStatus(
    String itemId,
    ItemStatus status,
  ) async {
    return _repositoryData.updateItemStatus(itemId, status);
  }

  Future<Result<bool, Failure>> updateListInfo(
    String listId,
    String title,
    String subtitle,
  ) async {
    return _repositoryData.updateListInfo(listId, title, subtitle);
  }

  Future<Result<bool, Failure>> deleteList(String listId) async {
    return _repositoryData.deleteList(listId);
  }
}
