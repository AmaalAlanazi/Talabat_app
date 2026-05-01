import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talabat_app/features/list_details/domain/use_cases/list_details_use_case.dart';
import 'package:talabat_app/features/list_details/presentation/cubit/list_details_state.dart';

class ListDetailsCubit extends Cubit<ListDetailsState> {
  final ListDetailsUseCase _listDetailsUseCase;

  ListDetailsCubit(this._listDetailsUseCase) : super(ListDetailsInitialState());

  Future<void> getListDetailsMethod() async {
    final result = await _listDetailsUseCase.getListDetails();
    result.when(
      (success) {
        //here is when success result
      },
      (whenError) {
       //here is when error result
      },
    );
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
