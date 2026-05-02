import 'package:equatable/equatable.dart';
import 'package:talabat_app/core/common/entities/grocery_item_entity.dart';
import 'package:talabat_app/core/common/entities/grocery_list_entity.dart';
import 'package:talabat_app/features/list_details/domain/entities/list_details_entity.dart';

abstract class ListDetailsState extends Equatable {
  const ListDetailsState();

  @override
  List<Object?> get props => [];
}

class ListDetailsInitialState extends ListDetailsState {}

class ListDetailsDeleteSuccessState extends ListDetailsState {}

class ListDetailsSuccessState extends ListDetailsState {
  final List<GroceryItemEntity> items;
  final GroceryListEntity listData;
  final List<UserEntity> users;

  const ListDetailsSuccessState({
    required this.listData,
    required this.items,
    required this.users,
  });

  ListDetailsSuccessState copyWith({
    List<GroceryItemEntity>? items,
    GroceryListEntity? listData,
    List<UserEntity>? users,
  }) {
    return ListDetailsSuccessState(
      items: items ?? this.items,
      listData: listData ?? this.listData,
      users: users ?? this.users,
    );
  }

  @override
  List<Object?> get props => [items, listData, users];
}

class ListDetailsLoadingState extends ListDetailsState {}

class ListDetailsErrorState extends ListDetailsState {
  final String message;
  const ListDetailsErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}
