import 'package:flutter/material.dart';
import '../pages/home_page.dart';
import '../widget/сastom_text_field.dart';
import '../design/colors.dart';
import '../design/images.dart';

class LogingPage extends StatefulWidget {
  final ValueChanged<bool> authorized;
  const LogingPage({super.key, required this.authorized});

  @override
  State<LogingPage> createState() => _LogingPageState();
}

class _LogingPageState extends State<LogingPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: logingPageColor,
      child: Center(
        child: Column(
          children: [
            const SizedBox(height: 248), //отступ от края экрана
            Text(
              "Otus.Food",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 81),
            CastomTextField(
              obscureText: false,
              hintText: "логин",
              prefixIcon: iconPersoneLoging,
            ),
            const SizedBox(height: 16), //отсуп между полями ввода
            CastomTextField(
              obscureText: true,
              hintText: "пароль",
              prefixIcon: iconLockLoging,
            ),
            const SizedBox(height: 40), //отсуп между полем и кнопкой
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                fixedSize: const Size(232, 48),
                padding: EdgeInsets.zero,
                backgroundColor: const Color(0XFF165932),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              onPressed: () {
                widget.authorized(true);
              },
              child: Text(
                "Войти",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
