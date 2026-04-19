import '../models/type_effectiveness.dart';

const typeEffectivenessList = <TypeEffectiveness>[
  TypeEffectiveness(
    typeName: '一般',
    notVeryEffective: ['岩石', '幽靈', '鋼'],
    superEffective: [],
  ),
  TypeEffectiveness(
    typeName: '草',
    notVeryEffective: ['草', '火', '飛行', '蟲', '毒', '龍', '鋼'],
    superEffective: ['水', '地面', '岩石'],
  ),
  TypeEffectiveness(
    typeName: '火',
    notVeryEffective: ['火', '水', '岩石', '龍'],
    superEffective: ['草', '蟲', '冰', '鋼'],
  ),
  TypeEffectiveness(
    typeName: '水',
    notVeryEffective: ['草', '水', '龍'],
    superEffective: ['火', '地面', '岩石'],
  ),
  TypeEffectiveness(
    typeName: '電',
    notVeryEffective: ['草', '電', '地面', '龍'],
    superEffective: ['水', '飛行'],
  ),
  TypeEffectiveness(
    typeName: '蟲',
    notVeryEffective: ['火', '飛行', '格鬥', '毒', '幽靈', '鋼', '妖精'],
    superEffective: ['草', '超能力', '惡'],
  ),
  TypeEffectiveness(
    typeName: '飛行',
    notVeryEffective: ['電', '岩石', '鋼'],
    superEffective: ['草', '蟲', '格鬥'],
  ),
  TypeEffectiveness(
    typeName: '岩石',
    notVeryEffective: ['格鬥', '地面', '鋼'],
    superEffective: ['火', '飛行', '蟲', '冰'],
  ),
  TypeEffectiveness(
    typeName: '毒',
    notVeryEffective: ['毒', '地面', '岩石', '幽靈', '鋼'],
    superEffective: ['草', '妖精'],
  ),
  TypeEffectiveness(
    typeName: '地面',
    notVeryEffective: ['草', '蟲', '飛行'],
    superEffective: ['火', '電', '毒', '岩石', '鋼'],
  ),
  TypeEffectiveness(
    typeName: '冰',
    notVeryEffective: ['火', '水', '冰', '鋼'],
    superEffective: ['草', '飛行', '地面', '龍'],
  ),
  TypeEffectiveness(
    typeName: '格鬥',
    notVeryEffective: ['飛行', '毒', '蟲', '超能力', '幽靈', '妖精'],
    superEffective: ['一般', '岩石', '冰', '惡', '鋼'],
  ),
  TypeEffectiveness(
    typeName: '超能力',
    notVeryEffective: ['超能力', '鋼', '惡'],
    superEffective: ['毒', '格鬥'],
  ),
  TypeEffectiveness(
    typeName: '幽靈',
    notVeryEffective: ['一般', '惡'],
    superEffective: ['超能力', '幽靈'],
  ),
  TypeEffectiveness(
    typeName: '龍',
    notVeryEffective: ['鋼', '妖精'],
    superEffective: ['龍'],
  ),
  TypeEffectiveness(
    typeName: '惡',
    notVeryEffective: ['格鬥', '惡', '妖精'],
    superEffective: ['超能力', '幽靈'],
  ),
  TypeEffectiveness(
    typeName: '鋼',
    notVeryEffective: ['火', '水', '電', '鋼'],
    superEffective: ['岩石', '冰', '妖精'],
  ),
  TypeEffectiveness(
    typeName: '妖精',
    notVeryEffective: ['火', '毒', '鋼'],
    superEffective: ['格鬥', '龍', '惡'],
  ),
];