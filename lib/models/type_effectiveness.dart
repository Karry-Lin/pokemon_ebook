class TypeEffectiveness {
  final String typeName; // 屬性名稱
  final List<String> notVeryEffective; // 不太有效
  final List<String> superEffective; // 超級有效

  const TypeEffectiveness({
    required this.typeName,
    required this.notVeryEffective,
    required this.superEffective,
  });
}
