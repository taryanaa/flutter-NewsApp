import 'package:flutter/material.dart';
import 'package:news_app/screens/news_screen.dart';

class TabBarScreen extends StatefulWidget {
  const TabBarScreen({super.key});

  @override
  State<TabBarScreen> createState() => _TabBarScreenState();
}

class _TabBarScreenState extends State<TabBarScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late List<String> _categories;
  late List<Widget> _tabs;

  @override
  void initState() {
    super.initState();
    _categories = [
      "Business",
      "Entertainment",
      "Health",
      "Science",
      "Sports",
      "Technology",
    ];
    _tabController = TabController(length: _categories.length, vsync: this);
    _tabs = _categories.map((category) => Tab(text: category)).toList();
    // This is where you would typically initialize your tab controller
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.orange),
        title: Text("News App"),
        titleTextStyle: TextStyle(
          fontStyle: FontStyle.italic,
          fontSize: 30,
          color: Colors.orange,
          fontWeight: FontWeight.bold,
        ),
        bottom: TabBar(
          controller: _tabController,
          tabs: _tabs,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          indicatorSize: TabBarIndicatorSize.label,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: _categories
            .map((category) => NewsScreen(category: category.toLowerCase()))
            .toList(),
        // children: [view(), view(), view(), view(), view(), view(), view()],
      ),
    );
  }

  Widget view() {
    return Center(child: Text("Konten akan ditampilkan di sini"));
  }
}
