class DeliveryAddress {
  final String name;
  final String line1;
  final String line2;
  final String mobile;
  final String email;

  const DeliveryAddress({
    required this.name,
    required this.line1,
    required this.line2,
    required this.mobile,
    required this.email,
  });

  Map<String, String> toMap() {
    return {
      'name': name,
      'line1': line1,
      'line2': line2,
      'mobile': mobile,
      'email': email,
    };
  }

  factory DeliveryAddress.fromMap(Map<String, String> map) {
    return DeliveryAddress(
      name: map['name']!,
      line1: map['line1']!,
      line2: map['line2']!,
      mobile: map['mobile']!,
      email: map['email']!,
    );
  }
}
