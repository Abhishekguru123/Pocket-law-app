class LawItem {
  final String section;
  final String official_Definition;
  final String app_explanation;
  final String examples;
  final String category;
  late final bool bookmarked;

  LawItem({
    required this.section,
    required this.official_Definition,
    required this.app_explanation,
    required this.examples,
    required this.category,
    this.bookmarked = false,
  });

  factory LawItem.fromMap(Map<String, dynamic> m, {bool bookmarked = false}) {
    return LawItem(
      section: m['section'].toString(),
      official_Definition: m['official_definition'] ?? '',
      app_explanation: m['app_explanation'] ?? '',
      examples: m['examples'] ?? '',
      category: m['category'] ?? '',
      bookmarked: bookmarked,
    );
  }
}
