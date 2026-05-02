import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:talabat_app/core/common/entities/grocery_list_entity.dart';
import 'package:talabat_app/core/errors/failure.dart';
import 'package:talabat_app/features/home/domain/repositories/home_repository_domain.dart';

@lazySingleton
class HomeUseCase {
  final HomeRepositoryDomain _repositoryData;

  HomeUseCase(this._repositoryData);

  Future<Result<List<GroceryListEntity>, Failure>> getGroceryLists() async {
    return _repositoryData.getGroceryLists();
  }
}
