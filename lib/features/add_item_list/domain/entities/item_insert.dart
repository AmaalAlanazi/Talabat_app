import 'package:equatable/equatable.dart';

class ItemInsert extends Equatable {
  final String? name;
  final String? quantity;
  final String? notes;
  final String? imagePath;
  final String? url;

  const ItemInsert({
    this.name,
    this.quantity,
    this.notes,
    this.imagePath,
    this.url,
  });

  ItemInsert copyWith({
    String? name,
    String? quantity,
    String? notes,
    String? imagePath,
    String? url,
  }) {
    return ItemInsert(
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      notes: notes ?? this.notes,
      imagePath: imagePath ?? this.imagePath,
      url: url ?? this.url,
    );
  }

  @override
  List<Object?> get props => [name, quantity, notes, imagePath, url];
}