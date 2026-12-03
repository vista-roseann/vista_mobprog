import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'newsfeed_screen.dart';
<<<<<<< HEAD
import 'notification_screen.dart';
=======

// The main screen: a "facebook" app bar and a bottom navigation bar
// (Home, Notifications). Tapping Home shows the newsfeed.
>>>>>>> 33c34f8783092bc81f150fa8722d27233ba11ca7

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

<<<<<<< HEAD
  static const List<String> _titles = [
    'VistaSpace',
    'Notifications',
    'Explore',
    'Profile',
  ];

  static const List<Widget> _pages = [
    NewsFeedScreen(),
    NotificationScreen(),
    _SimpleTab(icon: Icons.explore_outlined, message: 'Discover something new!'),
    _SimpleTab(icon: Icons.person_outline, message: 'Your profile'),
  ];

  void _onItemTapped(int index) => setState(() => _selectedIndex = index);
=======
  static const List<Widget> _pages = <Widget>[
    NewsFeedScreen(),
    Center(child: Text('Notifications')),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
>>>>>>> 33c34f8783092bc81f150fa8722d27233ba11ca7

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
<<<<<<< HEAD
          _titles[_selectedIndex],
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 24.sp,
=======
          'facebook',
          style: TextStyle(
            color: AppColors.facebookBlue,
            fontSize: 28.sp,
>>>>>>> 33c34f8783092bc81f150fa8722d27233ba11ca7
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
<<<<<<< HEAD
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none), activeIcon: Icon(Icons.notifications), label: 'Notifications'),
          BottomNavigationBarItem(icon: Icon(Icons.explore_outlined), activeIcon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profile'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.grey,
=======
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.facebookBlue,
>>>>>>> 33c34f8783092bc81f150fa8722d27233ba11ca7
        onTap: _onItemTapped,
      ),
    );
  }
}
<<<<<<< HEAD

class _SimpleTab extends StatelessWidget {
  const _SimpleTab({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 64, color: AppColors.primary),
          const SizedBox(height: 12),
          Text(message, style: const TextStyle(color: AppColors.grey, fontSize: 16)),
        ],
      ),
    );
  }
}
=======
>>>>>>> 33c34f8783092bc81f150fa8722d27233ba11ca7
