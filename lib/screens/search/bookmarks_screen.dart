import 'package:flutter/material.dart';
import 'package:LawEase/screens/search/law_detail_screen.dart';
import '../../models/law_detail_structure.dart';
import '../../repositories/database_repositories.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({Key? key}) : super(key: key);
  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  final repo = LawRepo();
  late Future<List<LawItem>> _bmFuture;

  @override
  void initState() {
    super.initState();
    _bmFuture = repo.getBookmarks();
  }

  // helper to fetch bookmarks (used by StreamBuilder)
  Future<List<LawItem>> _loadBookmarks() => repo.getBookmarks();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bookmarks')),
      body: StreamBuilder<void>(
        stream: repo.bookmarksStream, // listen to changes
        initialData: null,
        builder: (context, snapshot) {
          // whenever stream emits, re-run future to load latest bookmarks
          return FutureBuilder<List<LawItem>>(
            future: _loadBookmarks(),
            builder: (context, s) {
              if (s.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              final data = s.data ?? [];
              if (data.isEmpty) {
                return const Center(child: Text('No bookmarks yet'));
              }
              return ListView.builder(
                padding: const EdgeInsets.all(8),

                itemCount: data.length,
                itemBuilder: (_, i) {
                  final item = data[i];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      textColor: Theme.of(context).listTileTheme.textColor,
                      selectedColor: Theme.of(
                        context,
                      ).listTileTheme.selectedColor,
                      selectedTileColor: Theme.of(
                        context,
                      ).listTileTheme.selectedTileColor,

                      title: Text(item.category),
                      subtitle: Text(
                        item.official_Definition,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: IconButton(
                        icon: const Icon(
                          Icons.delete_rounded,
                          color: Colors.red,
                        ),
                        onPressed: () async {
                          await repo.toggleBookmark(
                            item,
                          ); // will remove; repo will notify
                          // no need to manually refresh — StreamBuilder will trigger FutureBuilder
                        },
                      ),
                      onTap: () {
                        // optional: open detail screen for that category/section
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => LawDetailScreen(item: item),
                          ),
                        );
                      },
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
