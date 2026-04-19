import 'package:flutter/material.dart';
import '../data/pokemon_summary_data.dart';
import '../models/pokemon_summary.dart';
import 'pokemon_detail_page.dart';
import '../utils/type_icon.dart';

class EvolutionPage extends StatelessWidget {
  const EvolutionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 20),
      children: [
        _familySection(
          context: context,
          family: PokemonFamily.charmander,
          title: '小火龍家族',
          chainNames: const ['小火龍', '火恐龍', '噴火龍'],
          extraFormNames: const ['超級噴火龍X', '超級噴火龍Y', '噴火龍超極巨化'],
        ),
        const SizedBox(height: 12),
        _familySection(
          context: context,
          family: PokemonFamily.squirtle,
          title: '傑尼龜家族',
          chainNames: const ['傑尼龜', '卡咪龜', '水箭龜'],
          extraFormNames: const ['超級水箭龜', '水箭龜超極巨化'],
        ),
        const SizedBox(height: 12),
        _familySection(
          context: context,
          family: PokemonFamily.bulbasaur,
          title: '妙蛙種子家族',
          chainNames: const ['妙蛙種子', '妙蛙草', '妙蛙花'],
          extraFormNames: const ['超級妙蛙花', '妙蛙花超極巨化'],
        ),
        const SizedBox(height: 12),
        _familySection(
          context: context,
          family: PokemonFamily.pichu,
          title: '皮丘家族',
          chainNames: const ['皮丘', '皮卡丘', '雷丘'],
          extraFormNames: const ['皮卡丘超極巨化', '阿羅拉雷丘'],
        ),
      ],
    );
  }

  Widget _familySection({
    required BuildContext context,
    required PokemonFamily family,
    required String title,
    required List<String> chainNames,
    required List<String> extraFormNames,
  }) {
    final chain = _pickByNames(family, chainNames);
    final extra = _pickByNames(family, extraFormNames);
    return Container(
      decoration: BoxDecoration(
        color: const Color(0x990E2A47),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0x445FA8FF)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'LXGWWenKaiMonoTC',
                fontSize: 20,
                color: Color(0xFFFFCB05),
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
              ),
            ),
            const SizedBox(height: 10),
              const Text(
                '進化鏈',
                style: TextStyle(
                  fontFamily: 'LXGWWenKaiMonoTC',
                  color: Colors.white70,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (int i = 0; i < chain.length; i++) ...[
                    _EvolutionNodeCard(
                      pokemon: chain[i],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PokemonDetailPage(summary: chain[i]),
                          ),
                        );
                      },
                    ),
                    if (i < chain.length - 1)
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Icon(
                          Icons.chevron_right_rounded,
                          color: Color(0xFFFFCB05),
                          size: 28,
                        ),
                      ),
                  ],
                ],
              ),
            ),
            if (extra.isNotEmpty) ...[
              const SizedBox(height: 12),
              const Text(
                '特殊型態',
                style: TextStyle(
                  fontFamily: 'LXGWWenKaiMonoTC',
                  color: Colors.white70,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (int i = 0; i < extra.length; i++) ...[
                      _EvolutionNodeCard(
                        pokemon: extra[i],
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PokemonDetailPage(summary: extra[i]),
                            ),
                          );
                        },
                      ),
                      if (i < extra.length - 1) const SizedBox(width: 10),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  List<PokemonSummary> _pickByNames(PokemonFamily family, List<String> names) {
    final familyList = pokemonSummaries
        .where((p) => p.family == family)
        .toList();
    return names
        .map(
          (name) => familyList
              .where((p) => p.zhName == name)
              .cast<PokemonSummary?>()
              .firstWhere((p) => p != null, orElse: () => null),
        )
        .whereType<PokemonSummary>()
        .toList();
  }
}

class _EvolutionNodeCard extends StatelessWidget {
  const _EvolutionNodeCard({required this.pokemon, required this.onTap});
  final PokemonSummary pokemon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const cardWidth = 152.0;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        width: cardWidth,
        padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
        decoration: BoxDecoration(
          color: const Color(0xCC0A223C),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0x335FA8FF)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 82,
              width: 82,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0x334FC3F7), Color(0x11000000)],
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Image.asset(pokemon.imageAsset, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '#${pokemon.id}',
              style: const TextStyle(
                color: Colors.white60,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              pokemon.zhName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'LXGWWenKaiMonoTC',
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 4),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 6,
              runSpacing: 4,
              children: pokemon.types
                  .map(
                    (type) => Image.asset(
                        pokemonTypeIconAsset(type),
                        width: 26,
                        height: 26,
                        fit: BoxFit.contain,
                      ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
