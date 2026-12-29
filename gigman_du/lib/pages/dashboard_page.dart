import 'package:material_ui/material_ui.dart';

import 'bottom_screen/chat_page.dart';
import 'bottom_screen/home_page.dart';
import 'bottom_screen/profile_page.dart';
import 'bottom_screen/search_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  static const _blue = Color(0xFF2F6BCB);
  static const _red = Color(0xFFC73A3A);
  static const _grey = Color(0xFFAAAAAA);

  static const List<Widget> _screens = [
    HomeScreen(),
    SearchScreen(),
    ChatScreen(),
    ProfileScreen(),
  ];

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: IndexedStack(index: _selectedIndex, children: _screens),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Quick action',
        backgroundColor: _red,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        onPressed: () {
          // TODO: add the floating button action here
        },
        child: const Icon(Icons.add_rounded),
      ),
      bottomNavigationBar: ColoredBox(
        color: Colors.white,
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _navItem(0, Icons.home_rounded, 'Home'),
                _navItem(1, Icons.search_rounded, 'Search'),
                _addButton(),
                _navItem(2, Icons.chat_rounded, 'Chat'),
                _navItem(3, Icons.person_rounded, 'Profile'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(int index, IconData icon, String label) {
    final selected = _selectedIndex == index;

    return IconButton(
      tooltip: label,
      onPressed: () => setState(() => _selectedIndex = index),
      icon: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 28, color: selected ? _blue : _grey),
          const SizedBox(height: 2),
          Container(
            width: 18,
            height: 2,
            color: selected ? _blue : Colors.transparent,
          ),
        ],
      ),
    );
  }

  Widget _addButton() {
    return IconButton.filled(
      tooltip: 'Add',
      onPressed: () {
        // TODO: open your create page here
      },
      style: IconButton.styleFrom(
        backgroundColor: _red,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      icon: const Icon(Icons.add_rounded, size: 26),
    );
  }
}
