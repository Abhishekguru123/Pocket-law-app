import 'package:flutter/material.dart';
import '../../repositories/database_repositories.dart';
import '../../models/law_detail_structure.dart';
import 'package:share_plus/share_plus.dart';
 // adjust to your model path

class LawDetailScreen extends StatefulWidget {
  final LawItem item;

  const LawDetailScreen({
    Key? key,
    required this.item,
  }) : super(key: key);

  @override
  State<LawDetailScreen> createState() => _LawDetailScreenState();
}

class _LawDetailScreenState extends State<LawDetailScreen> {
  final repo = LawRepo();
  late LawItem item;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    item = widget.item;
    _refreshItem();
  }

  Future<void> _refreshItem() async {
    final fresh = await repo.getBySectionAndCategory(
      item.section,
      item.category,
    );

    setState(() {
      item = fresh ?? item;
      loading = false;
    });
  }

  Future<void> _toggleBookmark() async {

    setState(() {
      item = LawItem(
        section: item.section,
        category: item.category,
        official_Definition: item.official_Definition,
        app_explanation: item.app_explanation,

        examples: item.examples,

        bookmarked: !item.bookmarked, // ⭐ sirf ye toggle
      );
    });
    await repo.toggleBookmark(item);

    // Refresh bookmark state
    // await _refreshItem();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          item.bookmarked
              ? "Saved to bookmarks"
              : "Removed from bookmarks",
        ),
      ),
    );
  }

  Future<void> _shareItem() async {
    final buffer = StringBuffer();
    buffer.writeln('Category: ${item.category}');
    buffer.writeln('Section: ${item.section}');
    buffer.writeln('');
    buffer.writeln('Official Definition:');
    buffer.writeln(item.official_Definition);
    buffer.writeln('');
    buffer.writeln('App Explanation:');
    buffer.writeln(item.app_explanation ?? item.app_explanation ?? '');
    buffer.writeln('');
    buffer.writeln('Example:');
    buffer.writeln(item.examples ?? item.examples ?? '');
    final textToShare = buffer.toString();

    try {
      await Share.share(textToShare, subject: '${item.category} — Section ${item.section}');
      // optional feedback

    } catch (e) {

    }
  }

  Widget _headerLabel(String text) {
    return Container(
      width: 400,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal:10),
      decoration: BoxDecoration(
        color: const Color(0xFF0B6EFD),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(

        text.toUpperCase(),
        style: const TextStyle(
          fontSize: 15,
          color: Colors.white,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  Widget _textBlock(String text) {
    return Container(
      padding: EdgeInsets.only(left:3.0),
      child: SelectableText(
        text,
        style: TextStyle(fontSize: 15,height:1.5 ,fontWeight: FontWeight.w500,color: Theme.of(context).brightness == Brightness.dark
            ? Color(0xFFB9C6D9)   // dark mode
            : Color(0xFF1F2937),),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(


        title: Text(
          item.category.toUpperCase(),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 0.6,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              item.bookmarked ? Icons.bookmark : Icons.bookmark_border,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white   // dark mode
                  : Colors.black,
            ),
            onPressed: _toggleBookmark,
          ),
          IconButton(
            icon: Icon(Icons.share, color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white   // dark mode
                : Colors.black,),
            onPressed: _shareItem,
          ),
        ],
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SECTION
              Text(
                "Section- ${item.section}",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // OFFICIAL DEFINITION
              _headerLabel("Definition"),
              const SizedBox(height: 8),
              _textBlock(item.official_Definition),
              const SizedBox(height: 20),

              // APP EXPLANATION
              _headerLabel("Explanation"),
              const SizedBox(height: 8),
              _textBlock(item.app_explanation ?? item.app_explanation),
              const SizedBox(height: 20),

              // EXAMPLE
              _headerLabel("Examples"),
              const SizedBox(height: 8),
              _textBlock(item.examples ?? item.examples),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
