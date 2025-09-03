import 'package:flutter/widgets.dart';

class Recipe {
  final int id;
  final String name;
  final int duration;
  final AssetImage photo;

  Recipe({
    required this.id,
    required this.name,
    required this.duration,
    required this.photo,
  });
}
