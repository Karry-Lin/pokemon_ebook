enum PokemonFamily {
  all,
  charmander, // 小火龍
  squirtle, // 傑尼龜
  bulbasaur, // 妙蛙種子
  pichu, // 皮丘
}

class PokemonSummary {
  const PokemonSummary({
    required this.id, // 圖鑑編號
    required this.zhName, // 中文名稱
    required this.enName, // 英文名稱
    required this.imageAsset, // 圖片路徑
    required this.family, // 家族
    required this.types, // 屬性
  });
  final String id;
  final String zhName;
  final String enName;
  final String imageAsset;
  final PokemonFamily family;
  final List<String> types;
}
