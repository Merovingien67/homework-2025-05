import 'package:flutter/material.dart';
import 'package:lab1/design/colors.dart';
import 'package:lab1/pages/repice_List.dart';
import '../design/images.dart';

class RepiceListPage extends StatelessWidget {
  const RepiceListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar: AppBar(),
      backgroundColor: backgroundColor,
      body: RepiceList(),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Image(image: iconPizza), label: 'Home'),
          BottomNavigationBarItem(
            icon: Image(image: iconPersone),
            label: 'Home',
          ),
        ],
      ),
    );
  }
}
