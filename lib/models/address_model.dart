class Address {
  final String type;
  final String name;
  final String line1;
  final String line2;
  final String mobile;

  const Address({
    required this.type,
    required this.name,
    required this.line1,
    required this.line2,
    required this.mobile,
  });

  Map<String, String> toMap() {
    return {
      'type': type,
      'name': name,
      'line1': line1,
      'line2': line2,
      'mobile': mobile,
    };
  }
}
