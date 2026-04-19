String pokemonTypeIconAsset(String type) {
  switch (type) {
    case '火':
      return 'assets/attr/fire.webp';
    case '水':
      return 'assets/attr/water.webp';
    case '草':
      return 'assets/attr/grass.webp';
    case '毒':
      return 'assets/attr/poison.webp';
    case '電':
      return 'assets/attr/electric.webp';
    case '飛行':
      return 'assets/attr/flying.webp';
    case '龍':
      return 'assets/attr/dragon.webp';
    case '超能力':
      return 'assets/attr/psychic.webp';
    default:
      return 'assets/attr/normal.webp';
  }
}
