class Product {
  final String name;
  final String subtitle;
  final double price;
  final String imagePath; // Use AssetImage or NetworkImage in real app

  const Product({
    required this.name,
    required this.subtitle,
    required this.price,
    required this.imagePath,
  });
}
