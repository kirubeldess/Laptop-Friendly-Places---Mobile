import 'package:flutter/material.dart';
import 'package:laptop_finder_mobile/features/bookmarks/data/bookmarks_provider.dart';
// import 'package:laptop_finder_mobile/features/map/domain/entities/place_entity.dart';
import 'package:provider/provider.dart';

class BookmarksPage extends StatelessWidget {
  const BookmarksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookmarks'),
      ),
      body: Consumer<BookmarksProvider>(
        builder: (context, bookmarksProvider, child) {
          final bookmarkedPlaces = bookmarksProvider.bookmarkedPlaces;
          if (bookmarkedPlaces.isEmpty) {
            return const Center(
              child: Text('No bookmarks yet.'),
            );
          }
          return ListView.builder(
            itemCount: bookmarkedPlaces.length,
            itemBuilder: (context, index) {
              final place = bookmarkedPlaces[index];
              return ListTile(
                title: Text(place.name),
                subtitle: Text(
                    '${place.latitude.toStringAsFixed(6)}, ${place.longitude.toStringAsFixed(6)}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () async {
                    final bookmarksProvider =
                        Provider.of<BookmarksProvider>(context, listen: false);
                    if (bookmarksProvider.isBookmarked(place)) {
                      bookmarksProvider.removeBookmark(place);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Removed from bookmarks!'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    } else {
                      bookmarksProvider.addBookmark(place);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Bookmarked!'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    }
                    Navigator.pop(context);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
