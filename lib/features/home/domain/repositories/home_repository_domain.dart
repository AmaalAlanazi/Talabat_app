import 'package:multiple_result/multiple_result.dart';
import 'package:talabat_app/core/common/entities/grocery_list_entity.dart';
import 'package:talabat_app/core/errors/failure.dart';

abstract class HomeRepositoryDomain {
  Future<Result<List<GroceryListEntity>, Failure>> getGroceryLists();
}