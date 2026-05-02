import 'package:equatable/equatable.dart';
import 'package:talabat_app/core/common/entities/grocery_item_entity.dart';
import 'package:talabat_app/core/common/entities/grocery_list_entity.dart';

abstract class ListDetailsState extends Equatable {
  const ListDetailsState();

  @override
  List<Object?> get props => [];
}

class ListDetailsInitialState extends ListDetailsState {}

class ListDetailsSuccessState extends ListDetailsState {
  final List<GroceryItemEntity> items;
  final GroceryListEntity listData;

  const ListDetailsSuccessState({required this.listData, required this.items});
  @override
  List<Object?> get props => [items, listData];
}

class ListDetailsLoadingState extends ListDetailsState {}

class ListDetailsErrorState extends ListDetailsState {
  final String message;
  const ListDetailsErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}
