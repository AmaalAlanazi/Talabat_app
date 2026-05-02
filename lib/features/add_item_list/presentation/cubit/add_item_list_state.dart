
import 'package:talabat_app/features/add_item_list/domain/entities/add_items_entity.dart';
import 'package:talabat_app/features/add_item_list/domain/entities/item_insert.dart';

abstract class AddItemsState {}

class AddItemsInitialState extends AddItemsState {}

class AddItemsLoadingState extends AddItemsState {}

class AddItemsSuccessSaveState extends AddItemsState {
  final AddItemsEntity data;

  AddItemsSuccessSaveState(this.data);
}

class ItemsUpdatedState extends AddItemsState {
  final List<ItemInsert> items;
  final String? imagePath;

  ItemsUpdatedState({
    required this.items,
    this.imagePath,
  });
}

class AddItemsErrorState extends AddItemsState {
  final String message;

  AddItemsErrorState({required this.message});
}

