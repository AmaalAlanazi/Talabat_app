import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:talabat_app/core/common/entities/grocery_item_entity.dart';
import 'package:talabat_app/core/common/entities/grocery_list_entity.dart';
import 'package:talabat_app/core/errors/failure.dart';
import 'package:talabat_app/features/list_details/domain/entities/list_details_entity.dart';
import 'package:talabat_app/features/list_details/domain/use_cases/list_details_use_case.dart';
import 'package:talabat_app/features/list_details/presentation/cubit/list_details_state.dart';

class ListDetailsCubit extends Cubit<ListDetailsState> {
  final ListDetailsUseCase _listDetailsUseCase;

  ListDetailsCubit(this._listDetailsUseCase) : super(ListDetailsInitialState());

  Future<void> getItems(GroceryListEntity listData) async {
    emit(ListDetailsLoadingState());

    final results = await Future.wait([
      _listDetailsUseCase.execute(listData.id),
      _listDetailsUseCase.getAllUsers(),
    ]);

    final itemsResult = results[0] as Result<List<GroceryItemEntity>, Failure>;
    final usersResult = results[1] as Result<List<UserEntity>, Failure>;

    itemsResult.when(
      (items) {
        usersResult.when(
          (users) {
            emit(
              ListDetailsSuccessState(
                items: items,
                listData: listData,
                users: users,
              ),
            );
          },
          (userError) {
            emit(ListDetailsErrorState(message: userError.message));
          },
        );
      },
      (itemError) {
        emit(ListDetailsErrorState(message: itemError.message));
      },
    );
  }
}
