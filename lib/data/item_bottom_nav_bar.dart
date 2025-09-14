import 'package:flutter/material.dart';
import '../design/images.dart';

// Списки для разных состояний бара
final List<BottomNavigationBarItem> loggedInItems = const [
  BottomNavigationBarItem(
    icon: Image(image: iconPizzaBNB),
    activeIcon: Image(image: activeIconPizzaBNB),
    label: 'Рецепты',
  ),
  BottomNavigationBarItem(
    icon: Icon(Icons.kitchen_outlined),
    activeIcon: Icon(Icons.kitchen),
    label: 'Холодильник',
  ),
  BottomNavigationBarItem(
    icon: Icon(Icons.favorite_outline),
    activeIcon: Icon(Icons.favorite),
    label: 'Избранное',
  ),
  BottomNavigationBarItem(
    icon: Image(image: iconPersoneBNB),
    activeIcon: Image(image: iconActiveiconPersoneBNB),
    label: 'Профиль',
  ),
];

final List<BottomNavigationBarItem> loggedOutItems = const [
  BottomNavigationBarItem(
    icon: Image(image: iconPizzaBNB),
    activeIcon: Image(image: activeIconPizzaBNB),
    label: 'Рецепты',
  ),
  BottomNavigationBarItem(
    icon: Image(image: iconPersoneBNB),
    activeIcon: Image(image: iconActiveiconPersoneBNB),
    label: 'Вход',
  ),
];
