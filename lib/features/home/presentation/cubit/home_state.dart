import 'package:equatable/equatable.dart';
import 'package:talabat_app/core/common/entities/grocery_list_entity.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitialState extends HomeState {}

class HomeLoadingState extends HomeState {}

class HomeSuccessState extends HomeState {
  final List<GroceryListEntity> groceryLists;

  const HomeSuccessState({required this.groceryLists});

  @override
  List<Object?> get props => [groceryLists];
}

class HomeErrorState extends HomeState {
  final String message;

  const HomeErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}