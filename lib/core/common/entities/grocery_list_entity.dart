class GroceryListEntity {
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
}
