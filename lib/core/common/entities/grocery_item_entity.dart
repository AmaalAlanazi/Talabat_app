import 'package:equatable/equatable.dart';

enum ItemStatus { Pending, Done, Not_Available }

class GroceryItemEntity extends Equatable {
  final String id;
  final String name;
  final String quantity;
  final String imageUrl;
  final ItemStatus status;

  const GroceryItemEntity({
    required this.id,
    required this.name,
    required this.quantity,
    required this.imageUrl,
    this.status = ItemStatus.Pending,
  });

  GroceryItemEntity copyWith({ItemStatus? status}) {
    return GroceryItemEntity(
      id: id,
      name: name,
      quantity: quantity,
      imageUrl: imageUrl,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [id, name, quantity, imageUrl, status];
}
