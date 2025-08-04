import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:problemx/pages/challenge_page/challenge_screen.dart';
import 'package:problemx/pages/home_screen.dart';
import 'package:problemx/pages/profile_page/profile_screen.dart';
import 'package:problemx/pages/search_screen.dart';
import 'package:problemx/screens/chat_notify/notify_screen.dart';
import 'package:problemx/screens/chat_notify/chatlist_page.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int selectedindex = 0;

  static const List _widgetOptions = [
    HomeScreen(),
    SearchScreen(),
    ChallangeScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ProblemX',style: TextStyle(fontWeight: FontWeight.bold),),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          // Changed the order: Chat icon first
          IconButton(
            icon: const Icon(Icons.chat),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const  ChatsListPage(),
                ),
              );
            },
          ),
          // Notification icon with a badge
          Badge(
            label: const Text('1'), // Placeholder for notification count
            child: IconButton(
              icon: const Icon(Icons.notifications),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => NotificationScreen(notifications: const []),
                  ),
                );
              },
            ),
          ),
          // Added space at the end of the AppBar
          const SizedBox(width: 8),
        ],
      ),
      backgroundColor: Colors.white,
      body: Center(child: _widgetOptions.elementAt(selectedindex)),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(blurRadius: 20, color: Colors.black.withOpacity(.1)),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8),
            child: GNav(
              rippleColor: Theme.of(context).colorScheme.primary,
              hoverColor: Colors.grey[100]!,
              gap: 8,
              activeColor: Colors.black,
              iconSize: 24,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              duration: const Duration(milliseconds: 400),
              tabBackgroundColor: Theme.of(
                context,
              ).colorScheme.primary.withOpacity(0.4),
              color: Colors.black,
              tabs: const [
                GButton(icon: Icons.home, text: 'Home'),
                GButton(icon: Icons.search, text: 'Search'),
                GButton(icon: Icons.track_changes, text: 'Challenges'),
                GButton(icon: Icons.person, text: 'Profile'),
              ],
              selectedIndex: selectedindex,
              onTabChange: (index) {
                setState(() {
                  selectedindex = index;
                });
              },
            ),
          ),
        ),
      ),
    );
  }
}