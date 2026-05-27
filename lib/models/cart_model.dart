class CartItem {
  final String id;
  final String name;
  final String subtitle;
  final double price;
  final String image;
  int quantity;
  bool isSelected;

  CartItem({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
    this.image = '',
    this.quantity = 1,
    this.isSelected = true,
  });

  double get total => price * quantity;

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      subtitle: json['subtitle'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      image: json['image'] ?? '',
      quantity: json['quantity'] ?? 1,
      isSelected: json['isSelected'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'subtitle': subtitle,
      'price': price,
      'image': image,
      'quantity': quantity,
      'isSelected': isSelected,
    };
  }

  CartItem copyWith({
    String? id,
    String? name,
    String? subtitle,
    double? price,
    String? image,
    int? quantity,
    bool? isSelected,
  }) {
    return CartItem(
      id: id ?? this.id,
      name: name ?? this.name,
      subtitle: subtitle ?? this.subtitle,
      price: price ?? this.price,
      image: image ?? this.image,
      quantity: quantity ?? this.quantity,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}

class LastMinuteProduct {
  final String id;
  final String name;
  final String subtitle;
  final double price;
  final String image;
  final String categoryId;
  final String subCategoryId;

  LastMinuteProduct({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.image,
    this.categoryId = '',
    this.subCategoryId = '',
  });

  factory LastMinuteProduct.fromJson(Map<String, dynamic> json) {
    return LastMinuteProduct(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      subtitle: json['subtitle'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      image: json['image'] ?? '',
      categoryId: json['categoryId'] ?? '',
      subCategoryId: json['subCategoryId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'subtitle': subtitle,
      'price': price,
      'image': image,
      'categoryId': categoryId,
      'subCategoryId': subCategoryId,
    };
  }
}

class CartSummary {
  final double itemsTotal;
  final double deliveryCharge;
  final double discount;
  final double grandTotal;
  final int itemCount;

  CartSummary({
    required this.itemsTotal,
    required this.deliveryCharge,
    required this.discount,
    required this.grandTotal,
    required this.itemCount,
  });

  factory CartSummary.calculate({
    required List<CartItem> items,
    required double deliveryCharge,
    required double discount,
  }) {
    final itemsTotal = items
        .where((item) => item.isSelected)
        .fold(0.0, (sum, item) => sum + item.total);
    final itemCount = items.where((item) => item.isSelected).length;
    final grandTotal = itemsTotal + deliveryCharge - discount;

    return CartSummary(
      itemsTotal: itemsTotal,
      deliveryCharge: deliveryCharge,
      discount: discount,
      grandTotal: grandTotal,
      itemCount: itemCount,
    );
  }

  String get formattedItemsTotal => '₹${itemsTotal.toStringAsFixed(2)}';
  String get formattedDeliveryCharge => '₹${deliveryCharge.toStringAsFixed(2)}';
  String get formattedDiscount => '₹${discount.toStringAsFixed(2)}';
  String get formattedGrandTotal => '₹${grandTotal.toStringAsFixed(2)}';
}
