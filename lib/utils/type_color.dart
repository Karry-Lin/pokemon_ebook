import 'package:flutter/material.dart';

Color pokemonTypeColor(String type) {
  switch (type) {
    case '火':
      return const Color.fromRGBO(255, 50, 5, 1);
    case '水':
      return const Color.fromRGBO(0, 148, 229, 1);
    case '草':
      return const Color.fromRGBO(146, 191, 25, 1);
    case '毒':
      return const Color.fromRGBO(190, 120, 190, 1);
    case '電':
      return const Color.fromRGBO(228, 183, 0, 1);
    case '飛行':
      return const Color.fromRGBO(121, 188, 215, 1);
    case '龍':
      return const Color.fromRGBO(60, 100, 200, 1);
    case '超能力':
      return const Color.fromRGBO(220, 120, 200, 1);
    default:
      return const Color.fromRGBO(160, 160, 160, 1);
  }
}
