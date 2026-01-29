import 'package:flutter/material.dart';
// import '../chat_history/chat_history_tab.dart';
import 'users_tab.dart';
import 'chat_history_tab.dart';
import 'widgets/top_switcher.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTab = 0;

  final PageController _pageController = PageController();

  void onTabChanged(int index) {
    setState(() => selectedTab = index);
    _pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TopSwitcher(selectedIndex: selectedTab, onChanged: onTabChanged),
        centerTitle: true,
      ),

      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: const [UsersTab(), ChatHistoryTab()],
      ),
    );
  }
}
