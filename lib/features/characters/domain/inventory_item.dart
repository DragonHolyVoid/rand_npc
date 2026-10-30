class InventoryItem {
  final String id;
  final String itemSlug;
  final String itemName;
  final String itemType;
  final String description;
  final int quantity;
  final bool equipped;

  const InventoryItem({
    required this.id,
    required this.itemSlug,
    required this.itemName,
    required this.itemType,
    required this.description,
    required this.quantity,
    required this.equipped,
  });
}