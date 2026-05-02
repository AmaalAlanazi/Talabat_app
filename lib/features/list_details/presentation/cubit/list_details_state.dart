import 'package:equatable/equatable.dart';
import 'package:talabat_app/core/common/entities/grocery_item_entity.dart';

abstract class ListDetailsState extends Equatable {
  const ListDetailsState();

  @override
  List<Object?> get props => [];
}

class ListDetailsInitialState extends ListDetailsState {}

class ListDetailsSuccessState extends ListDetailsState {
  final List<GroceryItemEntity> items;

  const ListDetailsSuccessState(this.items);
  @override
  List<Object?> get props => [items];
}

class ListDetailsLoadingState extends ListDetailsState {}

class ListDetailsErrorState extends ListDetailsState {
  final String message;
  const ListDetailsErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}
