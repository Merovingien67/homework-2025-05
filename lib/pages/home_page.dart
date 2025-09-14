import 'package:flutter/material.dart';
import 'package:lab1/design/colors.dart';
import '../pages/recipe_list.dart';
//import '../design/images.dart';
import '../widget/custom_bottom_nav_bar.dart';
import '../data/item_bottom_nav_bar.dart';
import '../pages/loging_page.dart';
import '../pages/fridge_page.dart';
import '../pages/favorites_page.dart';
import '../pages/profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  bool authorizedState = false;

  void loging(bool logingSate) {
    setState(() {
      authorizedState = logingSate;
      _currentIndex = 0;
    });
  }

  void _onTap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages =
        authorizedState
            ? [RecipeList(), FridgePage(), FavoritesPage(), ProfilePage()]
            : [RecipeList(), LogingPage(authorized: loging)];
    return Scaffold(
      //appBar: AppBar(),
      backgroundColor: backgroundColor,
      body: _pages[_currentIndex],
      bottomNavigationBar: CustomBottomNavBar(
        items: (authorizedState ? loggedInItems : loggedOutItems),
        onTap: _onTap,
        currentIndex: _currentIndex,
      ),
    );
  }
}
