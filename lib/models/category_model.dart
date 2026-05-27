import 'package:flutter/material.dart';

class CategoryModel {
  final String id;
  final String name;
  final String icon;
  final Color bgColor;
  final Color iconColor;
  final int productCount;
  final List<SubCategoryModel> subCategories;

  CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.bgColor,
    required this.iconColor,
    this.productCount = 0,
    this.subCategories = const [],
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      icon: json['icon'] ?? '',
      bgColor: Color(int.parse(json['bgColor'].replaceAll('#', '0xFF'))),
      iconColor: Color(int.parse(json['iconColor'].replaceAll('#', '0xFF'))),
      productCount: json['productCount'] ?? 0,
      subCategories: (json['subCategories'] as List<dynamic>?)
          ?.map((e) => SubCategoryModel.fromJson(e))
          .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'bgColor': '#${bgColor.value.toRadixString(16).substring(2)}',
      'iconColor': '#${iconColor.value.toRadixString(16).substring(2)}',
      'productCount': productCount,
      'subCategories': subCategories.map((e) => e.toJson()).toList(),
    };
  }

  static IconData _getIconDataFromString(String iconString) {
    if (iconString.isEmpty) return Icons.category;
    
    // Default icons mapping for common codes
    switch (iconString) {
      case '58859': return Icons.medical_services;
      case '983009': return Icons.favorite;
      case '58915': return Icons.sick;
      case '0xe56d': return Icons.restaurant;
      case '57406': return Icons.psychology;
      case '58152': return Icons.air;
      case '58724': return Icons.local_pharmacy;
      case '58669': return Icons.accessibility_new;
      case '58337': return Icons.water_drop;
      case '58916': return Icons.monitor_heart;
      default: return Icons.category;
    }
  }
}

class SubCategoryModel {
  final String id;
  final String name;
  final String icon;
  final Color bgColor;
  final Color iconColor;
  final int productCount;

  SubCategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.bgColor,
    required this.iconColor,
    this.productCount = 0,
  });

  factory SubCategoryModel.fromJson(Map<String, dynamic> json) {
    return SubCategoryModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      icon: json['icon'] ?? '',
      bgColor: Color(int.parse(json['bgColor'].replaceAll('#', '0xFF'))),
      iconColor: Color(int.parse(json['iconColor'].replaceAll('#', '0xFF'))),
      productCount: json['productCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'bgColor': '#${bgColor.value.toRadixString(16).substring(2)}',
      'iconColor': '#${iconColor.value.toRadixString(16).substring(2)}',
      'productCount': productCount,
    };
  }
}

class ProductModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final double originalPrice;
  final String discount;
  final String imageUrl;
  final bool inStock;
  final String categoryId;
  final String subCategoryId;

  ProductModel({
    required this.id,
    required this.name,
    this.description = '',
    required this.price,
    required this.originalPrice,
    required this.discount,
    this.imageUrl = '',
    this.inStock = true,
    required this.categoryId,
    this.subCategoryId = '',
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      originalPrice: (json['originalPrice'] ?? 0).toDouble(),
      discount: json['discount'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      inStock: json['inStock'] ?? true,
      categoryId: json['categoryId'] ?? '',
      subCategoryId: json['subCategoryId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'originalPrice': originalPrice,
      'discount': discount,
      'imageUrl': imageUrl,
      'inStock': inStock,
      'categoryId': categoryId,
      'subCategoryId': subCategoryId,
    };
  }

  String get formattedPrice => '₹${price.toStringAsFixed(2)}';
  String get formattedOriginalPrice => '₹${originalPrice.toStringAsFixed(2)}';
}
