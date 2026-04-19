import 'package:flutter/material.dart';
import 'package:LawEase/repositories/database_repositories.dart';
import 'package:LawEase/screens/search/category_list_screen.dart';
import 'package:LawEase/screens/search/detail_screen.dart';
import 'package:LawEase/screens/search/settings_screen.dart';

import 'package:LawEase/widgets/app_drawar.dart';
import 'package:LawEase/widgets/searchtextfield.dart';
import '../../services/categoriywidget.dart';
import '../../services/categorycardwidget.dart';

import 'search_screen.dart';
import 'bookmarks_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin<HomeScreen> {
  List<int> index = [0, 1, 2, 3];
  final pages = [
    HomeScreen(),
    SearchScreen(),
    BookmarksScreen(),
    SettingsScreen(),
  ];

  final repo = LawRepo();
  late Future<List<String>> cats;

  @override
  void initState() {
    super.initState();
    cats = repo.getCategories();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusManager.instance.primaryFocus?.unfocus();
    });
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final width = MediaQuery.of(context).size.width;

    // Responsive column count: 2 on phones, 4 on wide screens
    final crossAxisCount = width >= 900 ? 4 : (width >= 600 ? 3 : 2);
    return Scaffold(
      drawer: const AppDrawer(),
      // bottomNavigationBar: AppBottomNav(
      //   currentIndex: _index,
      //   onTap: (i) => setState(() => _index = i),
      // ),
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmarks_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const BookmarksScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const SearchScreen(autoFocus: true),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(right: 10.0, left: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 110,

                child: Card(
                  color: Theme.of(context).cardTheme.color,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Center(
                          child: Container(
                            width: 80,
                            height: 80,
                            child: Image(
                              image: AssetImage("assets/image/justice.png"),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "LawEase",
                                style: Theme.of(context).textTheme.displayLarge,
                              ),
                              SizedBox(height: 8),
                              Text(
                                "Quick Access to saved and legal Actions",
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 13),
              SearchTextField(
                hint: "Search laws, sections, keywords",

                readOnly: true, // acts as launcher
                onTap: () {
                  Navigator.of(context).push(
                    PageRouteBuilder(
                      transitionDuration: const Duration(milliseconds: 280),
                      reverseTransitionDuration: const Duration(
                        milliseconds: 220,
                      ),
                      pageBuilder: (context, animation, secondaryAnimation) {
                        // slide from right + fade
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0.2, 0.0),
                              end: Offset.zero,
                            ).animate(animation),
                            child: const SearchScreen(
                              initialQuery: "",
                              autoFocus: true,
                            ), // open SearchScreen (auto-focus there)
                          ),
                        );
                      },
                    ),
                  );
                  // WidgetsBinding.instance.addPostFrameCallback((_) {
                  //   // remove any focused node (primaryFocus can sometimes be null)
                  //   FocusManager.instance.primaryFocus?.unfocus();
                  //   // extra defensive
                  //   FocusScope.of(context).unfocus();
                  // });
                },
              ),
              SizedBox(height: 15),
              Text(
                "Browse Categories",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
              ),
              SizedBox(height: 15),
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 0,
                        vertical: 0,
                      ),
                      sliver: SliverGrid(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 1.3,
                            ),
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final cat = demoCategories[index];
                          return CategoryCard(
                            icon: cat.icon,
                            title: cat.title,
                            subtitle: cat.subtitle,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      DetailScreen(category: cat.title),
                                ),
                              );
                            },
                          );
                        }, childCount: 4),
                      ),
                    ),

                    // This puts the "View More" right after the grid content
                    SliverToBoxAdapter(
                      child: Padding(
                        // small top spacing and safe bottom padding so it never touches nav
                        padding: EdgeInsets.only(
                          top: 8.0,
                          right: 8.0,
                          bottom: MediaQuery.of(context).padding.bottom + 8.0,
                        ),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      CategoryListScreen(), // if you have a dedicated CategoriesScreen, use that instead
                                ),
                              );
                            },
                            child: Text("View More →", style: TextStyle()),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      // body: FutureBuilder<List<String>>(
      //   future: cats,
      //   builder: (_, s) {
      //     if (!s.hasData)
      //       return const Center(child: CircularProgressIndicator());
      //     final list = s.data!;
      //     return ListView.separated(
      //       itemCount: list.length,
      //       separatorBuilder: (_, __) => const Divider(height: 0),
      //       itemBuilder: (_, i) => ListTile(
      //         title: Text(list[i]),
      //         trailing: const Icon(Icons.chevron_right),
      //         onTap: () => Navigator.push(
      //           context,
      //           MaterialPageRoute(
      //             builder: (_) => CategoryListScreen(category: list[i]),
      //           ),
      //         ),
      //       ),
      //     );
      //   },
      // ),
    );
  }
}
