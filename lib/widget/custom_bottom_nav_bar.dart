import 'package:flutter/material.dart';
import '../data/item_bottom_nav_bar.dart';
import '../design/colors.dart';

class CustomBottomNavBar extends StatelessWidget {
  final List<BottomNavigationBarItem> items;
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      items: items,
      currentIndex: currentIndex,
      onTap: onTap,
      unselectedItemColor: Colors.grey,
      selectedItemColor: selectedItemColor,
      type:
          BottomNavigationBarType
              .fixed, //fixed (все элементы показывают и иконку, и label).
    );
  }
}
