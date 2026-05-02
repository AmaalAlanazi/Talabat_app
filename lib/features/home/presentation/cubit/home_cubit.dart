import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:talabat_app/features/home/domain/use_cases/home_use_case.dart';
import 'package:talabat_app/features/home/presentation/cubit/home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final HomeUseCase _homeUseCase;

  HomeCubit(this._homeUseCase) : super(HomeInitialState());

  Future<void> getGroceryListsMethod() async {
    emit(HomeLoadingState());

    final result = await _homeUseCase.getGroceryLists();

    result.when(
      (success) {
        emit(HomeSuccessState(groceryLists: success));
      },
      (whenError) {
        emit(HomeErrorState(message: whenError.message));
      },
    );
  }
}