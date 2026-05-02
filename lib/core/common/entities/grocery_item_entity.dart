class GroceryItemEntity {
  final String id;
  final String name;
  final String imageUrl;
  final String quantity;
  final String status;
  final String? notes;

  GroceryItemEntity({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.quantity,
    required this.status,
    this.notes,
  });
}
