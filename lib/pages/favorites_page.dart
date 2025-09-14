import 'package:flutter/material.dart';
import '../../pages/home_page.dart';
import '../../widget/сastom_text_field.dart';
import '../../design/colors.dart';
import '../../design/images.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: logingPageColor,
      child: Center(
        child: Column(
          children: [
            const SizedBox(height: 248), //отступ от края экрана
            Text(
              "Избранное",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 81),
          ],
        ),
      ),
    );
  }
}
