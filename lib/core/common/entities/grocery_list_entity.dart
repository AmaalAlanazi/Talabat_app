import 'package:equatable/equatable.dart';

class GroceryListEntity extends Equatable {
  final String id;
  final String imageUrl;
  final String title;
  final String subtitle;
  final int itemsCount;
  final DateTime date;
  final bool isClaimed;
  final String? claimedBy;
  final String? createdBy;

  const GroceryListEntity({
    required this.id,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.itemsCount,
    required this.date,
    required this.isClaimed,
    this.claimedBy,
    this.createdBy,
  });

  GroceryListEntity copyWith({
    String? id,
    String? imageUrl,
    String? title,
    String? subtitle,
    int? itemsCount,
    DateTime? date,
    bool? isClaimed,
    String? claimedBy,
    String? createdBy,
  }) {
    return GroceryListEntity(
      id: id ?? this.id,
      imageUrl: imageUrl ?? this.imageUrl,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      itemsCount: itemsCount ?? this.itemsCount,
      date: date ?? this.date,
      isClaimed: isClaimed ?? this.isClaimed,
      claimedBy: claimedBy ?? this.claimedBy,
      createdBy: createdBy ?? this.createdBy,
    );
  }

  @override
  List<Object?> get props => [
        id,
        imageUrl,
        title,
        subtitle,
        itemsCount,
        date,
        isClaimed,
        claimedBy,
        createdBy,
      ];
}