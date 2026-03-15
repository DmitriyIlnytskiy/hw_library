/// Abstract base class.
///
/// Defines the common properties and methods for all items in the library.
/// It cannot be instantiated directly (Abstraction).
abstract class LibraryItem {
  final String id;
  final String title;
  final int year;
  bool isBorrowed; // Mutable state to demonstrate interactivity

  LibraryItem({
    required this.id,
    required this.title,
    required this.year,
    this.isBorrowed = false,
  });

  /// Polymorphic getter – each subclass will provide its own implementation.
  String get itemType;
}
