class TipsTricksItemModel {
  final String title;
  final String description;
  final List<String> howToUse;

  const TipsTricksItemModel({
    required this.title,
    required this.description,
    this.howToUse = const [],
  });
}

