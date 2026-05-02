import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talabat_app/core/common/entities/grocery_list_entity.dart';
import 'package:talabat_app/features/list_details/domain/use_cases/list_details_use_case.dart';
import 'package:talabat_app/features/list_details/presentation/cubit/list_details_state.dart';

class ListDetailsCubit extends Cubit<ListDetailsState> {
  final ListDetailsUseCase _listDetailsUseCase;

  ListDetailsCubit(this._listDetailsUseCase) : super(ListDetailsInitialState());

  Future<void> getItems(GroceryListEntity listData) async {
    emit(ListDetailsLoadingState());

    final result = await _listDetailsUseCase.execute(listData.id);

    result.when(
      (items) {
        emit(ListDetailsSuccessState(items: items, listData: listData));
      },
      (whenError) {
        emit(ListDetailsErrorState(message: whenError.message));
      },
    );
  }
}
