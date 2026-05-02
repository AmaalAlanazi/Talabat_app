import 'package:equatable/equatable.dart';

class ItemInsert extends Equatable {
  final String? name;
  final double? price;
  final String? url;
  final String? imagePath;
  final String? description;

  const ItemInsert({
    this.name,
    this.price,
    this.url,
    this.imagePath,
    this.description,
  });

  ItemInsert copyWith({
    String? name,
    String? description,
    double? price,
    String? imagePath,
    String? url,
  }) {
    return ItemInsert(
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imagePath: imagePath ?? this.imagePath,
      url: url ?? this.url,
    );
  }

  @override
  List<Object?> get props => [name, price, url, imagePath, description];
}