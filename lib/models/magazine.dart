import 'library_item.dart';

/// Child class demonstrating Inheritance.
class Magazine extends LibraryItem {
  final int issueNumber;

  // Constructor using super parameters
  Magazine({
    required super.id,
    required super.title,
    required super.year,
    required this.issueNumber,
  });

  @override
  String get itemType => 'Magazine';
}
