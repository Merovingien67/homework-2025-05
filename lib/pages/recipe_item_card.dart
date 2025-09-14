import 'package:flutter/material.dart';
import '../design/colors.dart';
import '../design/size.dart';
import '../design/images.dart';
import '../models/recipe.dart';

class ItemCard extends StatelessWidget {
  final Recipe recipe;
  const ItemCard({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: heightCard,
      child: Card(
        margin: EdgeInsets.zero,
        color: cardColor,
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadiusCard),
        ),
        child: Row(children: <Widget>[_image(recipe), _title(recipe)]),
      ),
    );
  }
}

Widget _title(Recipe recipe) {
  return Expanded(
    // Expanded задаёт ширину карточки по ширене экрана, без него текст уходит за границу
    child: Padding(
      padding: const EdgeInsets.only(
        left: leftPaddinfTextCard,
        top: topPaddinfTextCard,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        //mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            recipe.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              height: 1, // убираем межстрочный интервал
              color: cardDescriptionColor, // цвет шрифта
              fontSize: fontSizeDescriptionCard, // размер шрифта
              fontWeight: FontWeight.w500, // жирность
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: topPaddinfClockCard,
              bottom: bottomPaddinfClockCard,
            ),
            child: Row(
              //mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Image(image: iconClock),
                const SizedBox(width: widthMarginsClockCard),
                Text(
                  '${recipe.duration} минут',
                  style: TextStyle(
                    height: 1, // убираем межстрочный интервал
                    color: cardCookingTimeColor, // цвет шрифта
                    fontSize: fontSizeCookingTimeCard, // размер шрифта
                    fontWeight: FontWeight.w400, // жирность
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _image(Recipe recipe) {
  return ClipRRect(
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(5),
      bottomLeft: Radius.circular(5),
    ),
    child: SizedBox(
      width: widthImageCard,
      height: heightImageCard,
      child: Image(image: recipe.photo, fit: BoxFit.cover),
    ),
  );
}
