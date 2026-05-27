import 'package:flutter/material.dart';

class OrderItem {
  final String name;
  final String quantity;
  final String price;
  final String? mrp;
  final String delivery;
  final bool hasDiscount;
  final String icon;
  final Color iconColor;

  const OrderItem({
    required this.name,
    required this.quantity,
    required this.price,
    this.mrp,
    required this.delivery,
    required this.hasDiscount,
    required this.icon,
    required this.iconColor,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'quantity': quantity,
      'price': price,
      'mrp': mrp,
      'delivery': delivery,
      'hasDiscount': hasDiscount,
      'icon': icon,
      'iconColor': iconColor,
    };
  }

  factory OrderItem.fromMap(Map<String, dynamic> map) {
    return OrderItem(
      name: map['name'] as String,
      quantity: map['quantity'] as String,
      price: map['price'] as String,
      mrp: map['mrp'] as String?,
      delivery: map['delivery'] as String,
      hasDiscount: map['hasDiscount'] as bool,
      icon: map['icon'] as String,
      iconColor: map['iconColor'] as Color,
    );
  }
}
