import 'library_item.dart';

/// Child class demonstrating Inheritance.
class Book extends LibraryItem {
  final String author;

  // Constructor passing shared properties to the superclass (LibraryItem)
  Book({
    required super.id,
    required super.title,
    required super.year,
    required this.author,
  });

  @override
  String get itemType => 'Book';
}
