import 'models/book.dart';
import 'models/library_item.dart';
import 'models/magazine.dart';

class LibraryCatalog {
  final List<LibraryItem> _items;

  // Private constructor
  LibraryCatalog._(this._items);

  // Getter to access the list securely
  List<LibraryItem> get items => _items;

  // Factory to populate our List with mixed child objects (Polymorphism in action)
  factory LibraryCatalog.sampleData() {
    return LibraryCatalog._([
      Book(id: 'b1', title: '1984', year: 1949, author: 'George Orwell'),
      Magazine(
        id: 'm1',
        title: 'National Geographic',
        year: 2024,
        issueNumber: 154,
      ),
      Book(id: 'b2', title: 'The Hobbit', year: 1937, author: 'J.R.R. Tolkien'),
      Magazine(id: 'm2', title: 'Time', year: 2024, issueNumber: 22),
    ]);
  }

  // Interactivity logic: Toggle the borrowed state
  void toggleBorrowState(String id) {
    // Finds the item in the list and flips its boolean state
    final item = _items.firstWhere((element) => element.id == id);
    item.isBorrowed = !item.isBorrowed;
  }
}
