import 'package:equatable/equatable.dart';

class AddItemsEntity extends Equatable {
  final String id;
  final String name;
  final String? image;
  final String? description;

  const AddItemsEntity({
    required this.id,
    required this.name,
    this.image,
    this.description,
  });

  @override
  List<Object?> get props => [id, name, image, description];
}
