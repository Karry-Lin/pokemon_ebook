import 'package:flutter/material.dart';

Color pokemonTypeColor(String type) {
  switch (type) {
    case '一般':
      return const Color.fromRGBO(160, 160, 160, 1);
    case '蟲':
      return const Color.fromRGBO(50, 180, 50, 1);
    case '岩石':
      return const Color.fromRGBO(160, 120, 80, 1);
    case '地面':
      return const Color.fromRGBO(204, 161, 66, 1);
    case '冰':
      return const Color.fromRGBO(0, 183, 238, 1);
    case '格鬥':
      return const Color.fromRGBO(200, 85, 0, 1);
    case '幽靈':
      return const Color.fromRGBO(140, 120, 240, 1);
    case '惡':
      return const Color.fromRGBO(100, 100, 100, 1);
    case '鋼':
      return const Color.fromRGBO(150, 180, 220, 1);
    case '妖精':
      return const Color.fromRGBO(255, 126, 184, 1);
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
