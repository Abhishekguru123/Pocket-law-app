import 'package:flutter/material.dart';
import 'package:LawEase/theme/app_theme.dart';
import '../../models/law_detail_structure.dart';
import '../../repositories/database_repositories.dart';

import 'law_detail_screen.dart';

class DetailScreen extends StatefulWidget {
  final String category;
  const DetailScreen({Key? key, required this.category}) : super(key: key);

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final repo = LawRepo();
  late Future<List<LawItem>> _itemsFuture;

  @override
  void initState() {
    super.initState();
    _itemsFuture = repo.getByCategory(widget.category);
  }

  // void _toggleBookmark(LawItem item) async {
  //   setState(() {
  //     item = LawItem(
  //       section: item.section,
  //       category: item.category,
  //       official_Definition: item.official_Definition,
  //       app_explanation: item.app_explanation,
  //
  //       examples: item.examples,
  //
  //       bookmarked: !item.bookmarked, // ⭐ sirf ye toggle
  //     );
  //   });
  //
  //   await repo.toggleBookmark(item);
  // }

  Widget _buildCard(List<LawItem> list, int index) {
    final item = list[index];
    final borderColor = Colors.grey.shade400;
    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 350),
            reverseTransitionDuration: const Duration(milliseconds: 280),
            pageBuilder: (context, animation, secondaryAnimation) {
              // build the destination page
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position:
                      Tween<Offset>(
                        begin: const Offset(0.12, 0.0),
                        end: Offset.zero,
                      ).animate(
                        CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeOutCubic,
                        ),
                      ),
                  child: LawDetailScreen(item: item),
                ),
              );
            },
          ),
        );
      },

      // onTap: () {
      //   Navigator.push(
      //     context,
      //     MaterialPageRoute(
      //       builder: (_) => LawDetailScreen(
      //         item: item,
      //       ),
      //     ),
      //   );
      // },
      child: Container(
        margin: EdgeInsets.only(left: 10.0, right: 10.0, bottom: 10.0),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: 1),
          boxShadow: [
            // subtle shadow
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Card(
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
          child: Padding(
            padding: const EdgeInsets.all(7),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // top row: small category name and bookmark
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.category,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: appAccent,
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        item.bookmarked
                            ? Icons.bookmark
                            : Icons.bookmark_border,
                      ),
                      onPressed: () async {
                        setState(() {
                          list[index] = LawItem(
                            section: item.section,
                            category: item.category,
                            official_Definition: item.official_Definition,
                            app_explanation: item.app_explanation,
                            examples: item.examples,
                            bookmarked: !item.bookmarked,
                          );
                        });

                        await repo.toggleBookmark(list[index]);
                      },
                    ),
                  ],
                ),

                SizedBox(height: 6),
                Text(
                  "Official: " + item.official_Definition,
                  style: Theme.of(
                    context,
                  ).textTheme.displayLarge?.copyWith(fontSize: 14),
                ),
                SizedBox(height: 6),
                Text("Simple: ${item.app_explanation}"),
                SizedBox(height: 6),
                Text(
                  "Example: ${item.examples}",
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
                // optionally show section number on bottom right
                SizedBox(height: 7),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Text(
                    'Section: ${item.section}',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),
      body: FutureBuilder<List<LawItem>>(
        future: _itemsFuture,
        builder: (_, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final list = snapshot.data ?? [];
          if (list.isEmpty) {
            return const Center(child: Text('No entries found'));
          }
          // Use ListView of cards
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: list.length,
            itemBuilder: (_, i) => _buildCard(list, i),
          );
        },
      ),
    );
  }
}
