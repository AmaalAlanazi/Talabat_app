import 'package:injectable/injectable.dart';
import 'package:talabat_app/features/add_item_list/domain/entities/item_insert.dart';

@lazySingleton
class InsertService {
  String? nameList;
  String? pathImageList;
  String? description;
  List<ItemInsert> itemInserts = [];
  InsertService();
}
