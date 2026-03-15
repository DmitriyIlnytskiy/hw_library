import 'package:flutter/material.dart';
import 'library_catalog.dart';
import 'models/book.dart';
import 'models/magazine.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  late LibraryCatalog _catalog;

  @override
  void initState() {
    super.initState();
    // Initialize our catalog with sample data
    _catalog = LibraryCatalog.sampleData();
  }

  void _onItemTapped(String id) {
    setState(() {
      _catalog.toggleBorrowState(id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Library'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      // Use ListView.builder to efficiently render the List of LibraryItems
      body: ListView.builder(
        itemCount: _catalog.items.length,
        itemBuilder: (context, index) {
          final item = _catalog.items[index];

          // Determine subtitle based on specific subclass types
          String subtitleText = 'Year: ${item.year}';
          if (item is Book) {
            subtitleText += ' • Author: ${item.author}';
          } else if (item is Magazine) {
            subtitleText += ' • Issue: #${item.issueNumber}';
          }

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              // Change icon dynamically based on the polymorphic getter
              leading: Icon(
                item.itemType == 'Book' ? Icons.book : Icons.article,
                size: 40,
                color: item.isBorrowed ? Colors.grey : Colors.blueAccent,
              ),
              title: Text(
                item.title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  decoration: item.isBorrowed
                      ? TextDecoration.lineThrough
                      : null,
                ),
              ),
              subtitle: Text(subtitleText),
              trailing: ElevatedButton(
                onPressed: () => _onItemTapped(item.id),
                style: ElevatedButton.styleFrom(
                  backgroundColor: item.isBorrowed
                      ? Colors.grey.shade300
                      : Colors.blue.shade100,
                ),
                child: Text(item.isBorrowed ? 'Return' : 'Borrow'),
              ),
            ),
          );
        },
      ),
    );
  }
}
