class DeliveryItem {
  final String name;
  final String quantity;
  final String imagePath;

  const DeliveryItem({
    required this.name,
    required this.quantity,
    required this.imagePath,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'qty': quantity,
      'image': imagePath,
    };
  }
}
