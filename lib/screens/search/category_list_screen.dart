import 'package:flutter/material.dart';
import 'package:LawEase/screens/search/detail_screen.dart';
import '../../services/categoriywidget.dart';
import '../../services/categorycardwidget.dart';

class CategoryListScreen extends StatefulWidget {
  const CategoryListScreen({super.key});

  @override
  State<CategoryListScreen> createState() => _CategoryListScreenState();
}

class _CategoryListScreenState extends State<CategoryListScreen> {
  @override
  Widget build(BuildContext context) {
    // use SafeArea and padding for good spacing
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Categories",
          style: Theme.of(context).textTheme.displayLarge,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          // Put the scrollable slivers directly as the body
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.symmetric(vertical: 0),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1.2,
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
                            builder: (context) =>
                                DetailScreen(category: cat.title),
                          ),
                        );
                      },
                    );
                  }, childCount: demoCategories.length),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
