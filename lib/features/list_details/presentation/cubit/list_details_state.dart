import 'package:equatable/equatable.dart';

abstract class ListDetailsState extends Equatable {
  const ListDetailsState();

  @override
  List<Object?> get props => [];
}

class ListDetailsInitialState extends ListDetailsState {}
class ListDetailsSuccessState extends ListDetailsState {}

class ListDetailsErrorState extends ListDetailsState {
  final String message;
  const ListDetailsErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

