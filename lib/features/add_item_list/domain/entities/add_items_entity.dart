import 'package:equatable/equatable.dart';

class AddItemsEntity extends Equatable {
  final String id;
  final String name;
  final double price;
  final String? image;
  final String? description;

  const AddItemsEntity({
    required this.id,
    required this.name,
    required this.price,
    this.image,
    this.description,
  });

  @override
  List<Object?> get props => [id, name, price, image, description];
}
