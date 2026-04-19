import 'package:flutter/material.dart';
import 'package:LawEase/services/build_result_card_Theme.dart';
import '../../models/law_detail_structure.dart';
import '../../repositories/database_repositories.dart';

import 'law_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  final String initialQuery;
  final bool autoFocus;

  const SearchScreen({Key? key, this.initialQuery = "", this.autoFocus = false})
    : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final repo = LawRepo();

  // initialize here so it's always non-null before build
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  List<LawItem> results = [];
  String query = '';

  // keep a reference to the listener so we can remove it in dispose
  late final VoidCallback _controllerListener;

  @override
  void initState() {
    super.initState();
    // set initial text
    _controller.text = widget.initialQuery;
    query = widget.initialQuery;

    // listener for showing/hiding clear icon
    _controllerListener = () {
      if (mounted) setState(() {});
    };
    _controller.addListener(_controllerListener);

    // request focus after first frame and run initial search if needed
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.autoFocus) _focusNode.requestFocus();
      if (widget.initialQuery.trim().isNotEmpty) {
        _doSearch(widget.initialQuery.trim());
      }
    });
  }

  @override
  void dispose() {
    // remove the same listener we added
    _controller.removeListener(_controllerListener);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _doSearch(String q) async {
    setState(() => query = q);
    if (q.trim().isEmpty) {
      setState(() => results = []);
      return;
    }
    final r = await repo.searchByKeyword(q);
    if (mounted) setState(() => results = r);
  }

  TextSpan _highlightText(
    String text,
    String query,
    TextStyle normal,
    TextStyle highlight,
  ) {
    if (query.isEmpty) return TextSpan(text: text, style: normal);
    final lcText = text.toLowerCase();
    final lcQuery = query.toLowerCase();
    final spans = <TextSpan>[];
    int start = 0;
    while (true) {
      final index = lcText.indexOf(lcQuery, start);
      if (index < 0) {
        spans.add(TextSpan(text: text.substring(start), style: normal));
        break;
      }
      if (index > start)
        spans.add(TextSpan(text: text.substring(start, index), style: normal));
      spans.add(
        TextSpan(
          text: text.substring(index, index + query.length),
          style: highlight,
        ),
      );
      start = index + query.length;
    }
    return TextSpan(children: spans);
  }

  Widget _buildResultCard(LawItem item,int index) {
    final ext = Theme.of(context).extension<BuildResultCardTheme>();
    final normal = ext?.normal;
    final highlight = ext?.highlight;
    final borderColor = Colors.grey.shade200;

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
        margin: EdgeInsets.only(left: 12.0, right: 12.0, bottom: 14.0),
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
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),

          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: RichText(
                        text: _highlightText(
                          item.category ?? '',
                          query,
                          TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                ? Colors
                                      .white // dark mode
                                : Colors.black,
                          ),
                          TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: Icon(
                        results[index].bookmarked
                            ? Icons.bookmark
                            : Icons.bookmark_border,
                      ),
                      onPressed: () async {
                        setState(() {
                          results[index] = LawItem(
                            section: item.section,
                            category: item.category,
                            official_Definition: item.official_Definition,
                            app_explanation: item.app_explanation,

                            examples: item.examples,

                            bookmarked: !results[index].bookmarked, // ⭐ sirf ye toggle
                          );
                        });

                        await repo.toggleBookmark(results[index]);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                RichText(
                  text: _highlightText(
                    "Official: ${item.official_Definition ?? ''}",
                    query,
                    normal!,
                    highlight!,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                RichText(
                  text: _highlightText(
                    "Simple: ${item.app_explanation ?? ''}",
                    query,
                    normal,
                    highlight,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                RichText(
                  text: _highlightText(
                    "Example: ${item.examples ?? ''}",
                    query,
                    normal,
                    highlight,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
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
      appBar: AppBar(title: const Text('Search')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: SizedBox(
                height: 50,
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  onChanged: _doSearch,
                  textInputAction: TextInputAction.search,
                  onSubmitted: (v) => _doSearch(v),
                  decoration: InputDecoration(
                    hintText: 'Search laws, sections, keywords',
                    hintStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.normal,
                    ),
                    prefixIcon: const Icon(Icons.search, size: 23),
                    suffixIcon: _controller.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _controller.clear();
                              _doSearch('');
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(
                        color: Color(0xFF0B6EFD),
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 18),
            Expanded(
              child: results.isEmpty
                  ? Center(
                      child: Text(
                        query.isEmpty
                            ? 'Type a keyword to search'
                            : 'No results for "$query"',
                      ),
                    )
                  : ListView.builder(
                      itemCount: results.length,
                      itemBuilder: (_, i) => _buildResultCard(results[i],i),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
