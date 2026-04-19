class PokemonMove {
  const PokemonMove({
    required this.name, // 招式名稱
    required this.description, // 招式說明
    required this.type, // 招式屬性
    required this.category, // 招式分類
    required this.power, // 招式威力
    required this.accuracy, // 招式命中
    required this.pp, // 招式 PP
  });

  final String name;
  final String description;
  final String type;
  final String category;
  final String power;
  final String accuracy;
  final String pp;
}

class PokemonBaseStats {
  const PokemonBaseStats({
    required this.hp, // HP
    required this.attack, // 攻擊
    required this.defense, // 防禦
    required this.spAttack, // 特攻
    required this.spDefense, // 特防
    required this.speed, // 速度
  });

  final String hp;
  final String attack;
  final String defense;
  final String spAttack;
  final String spDefense;
  final String speed;
}

class PokemonDetail {
  const PokemonDetail({
    required this.zhName, // 中文名稱
    required this.enName, // 英文名稱
    required this.dexNo, // 圖鑑編號
    required this.imageAsset, // 圖片路徑
    required this.types, // 屬性
    required this.weaknesses, // 弱點
    required this.classification, // 分類
    required this.height, // 身高
    required this.weight, // 體重
    required this.genderRatio, // 性別比例
    required this.ability, // 特性
    required this.hiddenAbility, // 隱藏特性
    required this.form, // 形態
    required this.description, // 介紹
    required this.baseStats, // 基礎數值
    required this.moves, // 招式列表
  });

  final String zhName;
  final String enName;
  final String dexNo;
  final String imageAsset;
  final List<String> types;
  final List<String> weaknesses;
  final String classification;
  final String height;
  final String weight;
  final String genderRatio;
  final String ability;
  final String hiddenAbility;
  final String form;
  final String description;
  final PokemonBaseStats baseStats;
  final List<PokemonMove> moves;
}
