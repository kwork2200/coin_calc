class Coupon {
  final String id;
  final String code;
  final String description;
  final double discountAmount;
  final double discountPercentage;
  final double minOrderAmount;
  final double maxDiscountAmount;
  final DateTime expiryDate;
  final bool isActive;
  final int usageLimit;
  final int usedCount;

  Coupon({
    required this.id,
    required this.code,
    required this.description,
    this.discountAmount = 0.0,
    this.discountPercentage = 0.0,
    this.minOrderAmount = 0.0,
    this.maxDiscountAmount = double.infinity,
    required this.expiryDate,
    this.isActive = true,
    this.usageLimit = -1,
    this.usedCount = 0,
  });

  factory Coupon.fromJson(Map<String, dynamic> json) {
    return Coupon(
      id: json['id'] ?? '',
      code: json['code'] ?? '',
      description: json['description'] ?? '',
      discountAmount: (json['discountAmount'] ?? 0.0).toDouble(),
      discountPercentage: (json['discountPercentage'] ?? 0.0).toDouble(),
      minOrderAmount: (json['minOrderAmount'] ?? 0.0).toDouble(),
      maxDiscountAmount: (json['maxDiscountAmount'] ?? double.infinity).toDouble(),
      expiryDate: DateTime.parse(json['expiryDate'] ?? DateTime.now().toIso8601String()),
      isActive: json['isActive'] ?? true,
      usageLimit: json['usageLimit'] ?? -1,
      usedCount: json['usedCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'code': code,
      'description': description,
      'discountAmount': discountAmount,
      'discountPercentage': discountPercentage,
      'minOrderAmount': minOrderAmount,
      'maxDiscountAmount': maxDiscountAmount,
      'expiryDate': expiryDate.toIso8601String(),
      'isActive': isActive,
      'usageLimit': usageLimit,
      'usedCount': usedCount,
    };
  }

  double calculateDiscount(double orderTotal) {
    if (!isActive || orderTotal < minOrderAmount) return 0.0;
    
    double discount = 0.0;
    if (discountPercentage > 0) {
      discount = orderTotal * (discountPercentage / 100);
      if (discount > maxDiscountAmount) {
        discount = maxDiscountAmount;
      }
    } else if (discountAmount > 0) {
      discount = discountAmount;
    }
    
    return discount;
  }

  bool isValid(double orderTotal) {
    if (!isActive) return false;
    if (DateTime.now().isAfter(expiryDate)) return false;
    if (usageLimit != -1 && usedCount >= usageLimit) return false;
    if (orderTotal < minOrderAmount) return false;
    return true;
  }

  @override
  String toString() {
    return 'Coupon(code: $code, description: $description, discount: ${discountPercentage > 0 ? '$discountPercentage%' : '₹$discountAmount'})';
  }
}
