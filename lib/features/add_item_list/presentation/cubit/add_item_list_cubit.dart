import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:talabat_app/features/add_item_list/domain/entities/item_insert.dart';
import 'package:talabat_app/features/add_item_list/domain/use_cases/add_item_list_use_case.dart';
import 'package:talabat_app/features/add_item_list/presentation/cubit/add_item_list_state.dart';
import 'package:talabat_app/features/loading/presentation/cubit/loading_state.dart';
import 'package:talabat_app/features/search/domain/entities/search_entity.dart';

class AddItemsCubit extends Cubit<AddItemsState> {
  final AddItemsUseCase _useCase;

  AddItemsCubit(this._useCase) : super(AddItemsInitialState());

  final ImagePicker picker = ImagePicker();

  String? name;
  String? description;
  String? imagePath;

  List<ItemInsert> items = [];

  void emitUpdate() {
    emit(ItemsUpdatedState(items: List.from(items), imagePath: imagePath));
  }

  void addItem() {
    items.add(ItemInsert());
    emitUpdate();
  }

  void removeItem(int index) {
    items.removeAt(index);
    emitUpdate();
  }

 void updateItem({
  required int index,
  String? name,
  String? quantity,
  String? notes,
  String? imagePath,
}) {
  final item = items[index];

  items[index] = item.copyWith(
    name: name ?? item.name,
    quantity: quantity ?? item.quantity,
    notes: notes ?? item.notes,
    imagePath: imagePath ?? item.imagePath,
  );

  emitUpdate();
}
void selectItemFromMenu({
  required int index,
  required SearchEntity item,
}) {
  items[index] = items[index].copyWith(
    name: item.nameAr,
    url: item.imageUrl,
    imagePath: null,
  );

  emitUpdate();
}

  Future<void> pickListImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    imagePath = picked.path;
    emitUpdate();
  }

  Future<void> pickItemImage(int index) async {
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    items[index] = items[index].copyWith(imagePath: picked.path, url: null);

    emitUpdate();
  }

  void updateName(String value) {
    name = value;
  }

  void updateDescription(String value) {
    description = value;
  }

  Future<void> save() async {
    emit(AddItemsLoadingState());
    if (name == null || name!.isEmpty) {
      emit(AddItemsErrorState(message: "Name is required"));
      return;
    }

    if (items.isEmpty) {
      emit(AddItemsErrorState(message: "Add at least one item"));
      return;
    }


    final result = await _useCase.insert(
      name: name,
      description: description,
      imagePath: imagePath,
      items: items,
    );

    result.when(
      (success) {
        emit(AddItemsSuccessSaveState(success));
        clear();
      },
      (error) {
        emit(AddItemsErrorState(message: error.message));
      },
    );
  }

  void clear() {
    name = null;
    description = null;
    imagePath = null;
    items.clear();
    emitUpdate();
  }
}
