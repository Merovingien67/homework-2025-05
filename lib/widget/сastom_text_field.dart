import 'package:flutter/material.dart';

class CastomTextField extends StatelessWidget {
  final bool obscureText;
  final String hintText;
  final Icon prefixIcon;
  const CastomTextField({
    super.key,
    required this.obscureText,
    required this.hintText,
    required this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      width: 232, //ширина поля ввода
      child: TextField(
        obscureText: obscureText,
        decoration: InputDecoration(
          prefixIcon: prefixIcon,
          hintText: hintText, //подсказка внутри
          hintStyle: TextStyle(color: Colors.grey, fontSize: 16),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10), //скругление всех углов
            borderSide: BorderSide.none, //без рамки
          ),
        ),
      ),
    );
  }
}
