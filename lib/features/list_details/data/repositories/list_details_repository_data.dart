import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:talabat_app/core/common/entities/grocery_item_entity.dart';
import 'package:talabat_app/core/common/models/grocery_item_model/grocery_item_model.dart';
import 'package:talabat_app/core/errors/network_exceptions.dart';
import 'package:talabat_app/core/errors/failure.dart';

import 'package:talabat_app/features/list_details/data/datasources/list_details_remote_data_source.dart';
import 'package:talabat_app/features/list_details/data/models/user_model.dart';
import 'package:talabat_app/features/list_details/domain/entities/list_details_entity.dart';
import 'package:talabat_app/features/list_details/domain/repositories/list_details_repository_domain.dart';

@LazySingleton(as: ListDetailsRepositoryDomain)
class ListDetailsRepositoryData implements ListDetailsRepositoryDomain {
  final BaseListDetailsRemoteDataSource remoteDataSource;

  ListDetailsRepositoryData(this.remoteDataSource);

  @override
  Future<Result<List<GroceryItemEntity>, Failure>> getListItems(
    String listId,
  ) async {
    try {
      final response = await remoteDataSource.getListItems(listId);
      final entities = response.map((m) => m.toEntity()).toList();
      return Success(entities);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }

  @override
  Future<Result<List<UserEntity>, Failure>> getAllUsers() async {
    try {
      final response = await remoteDataSource.getAllUsers();
      final entities = response.map((model) => model.toEntity()).toList();
      return Success(entities);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }

  @override
  Future<Result<bool, Failure>> claimList(String listId) async {
    try {
      final response = await remoteDataSource.claimList(listId);
      return Success(response);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }

  @override
  Future<Result<bool, Failure>> updateItemStatus(
    String itemId,
    ItemStatus status,
  ) async {
    try {
      final response = await remoteDataSource.updateItemStatus(
        itemId,
        status.name,
      );
      return Success(response);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }

  @override
  Future<Result<bool, Failure>> updateListInfo(
    String listId,
    String title,
    String subtitle,
  ) async {
    try {
      final response = await remoteDataSource.updateListInfo(
        listId,
        title,
        subtitle,
      );
      return Success(response);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }

  @override
  Future<Result<bool, Failure>> deleteList(String listId) async {
    try {
      final response = await remoteDataSource.deleteList(listId);
      return Success(response);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
