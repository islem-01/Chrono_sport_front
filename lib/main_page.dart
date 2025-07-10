import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

import 'pages/home_page.dart';
import 'pages/search_page.dart';
import 'pages/EventPage.dart';
import 'pages/Inscription_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  final Color _primaryColor = const Color(0xFFE7060E); // Red
  final Color _secondaryColor = Colors.black; // Black

  final List<Widget> _pages = const [
    HomePage(),
    SearchPage(),
    EventPage(),
    InscriptionPage(),
  ];

  final List<IconData> _icons = [
    Icons.home,
    Icons.search,
    Icons.event,
    Icons.person,
  ];

  final List<String> _labels = [
    "Accueil",
    "Recherche",
    "Événements",
    "Profil",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: CurvedNavigationBar(
        index: _currentIndex,
        height: 60,
        backgroundColor: Colors.transparent,
        color: _primaryColor,
        buttonBackgroundColor: Colors.white,
        animationDuration: const Duration(milliseconds: 300),
        animationCurve: Curves.easeInOut,
        items: List.generate(_icons.length, (index) {
          final bool isSelected = _currentIndex == index;
          return _buildNavItem(_icons[index], _labels[index], isSelected);
        }),
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isSelected) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: 26,
          color: isSelected ? _primaryColor : Colors.white,
        ),
        const SizedBox(height: 2),
        if (isSelected)
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: _secondaryColor,
            ),
          ),
      ],
    );
  }
}
