import 'package:flutter/material.dart';
import '../data/type_effectiveness_data.dart';
import '../utils/type_color.dart';
import '../utils/type_icon.dart';

class TypePage extends StatelessWidget {
  const TypePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 18),
      itemCount: typeEffectivenessList.length,
      itemBuilder: (context, index) {
        final item = typeEffectivenessList[index];
        final typeColor = pokemonTypeColor(item.typeName);

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          clipBehavior: Clip.antiAlias,
          elevation: 0.5,
          color: Color.alphaBlend(
            typeColor.withValues(alpha: 0.13),
            const Color(0xAA0E2A47),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: typeColor.withValues(alpha: 0.45)),
          ),
          child: Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              iconColor: Colors.white70,
              collapsedIconColor: Colors.white70,
              title: _TypeTileHeader(
                typeName: item.typeName,
                typeColor: typeColor,
              ),
              children: [
                _EffectSection(
                  title: '非常有效',
                  values: item.superEffective,
                  labelColor: const Color(0xFFA9F2B8),
                  accentColor: const Color(0xFF2E7D32),
                ),
                const SizedBox(height: 10),
                _EffectSection(
                  title: '不太有效',
                  values: item.notVeryEffective,
                  labelColor: const Color(0xFFFFD3A8),
                  accentColor: const Color(0xFFB8691C),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TypeTileHeader extends StatelessWidget {
  final String typeName;
  final Color typeColor;

  const _TypeTileHeader({
    required this.typeName,
    required this.typeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          pokemonTypeIconAsset(typeName),
          width: 24,
          height: 24,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 10),
        Text(
          '$typeName屬性',
          style: TextStyle(
            fontFamily: 'LXGWWenKaiMonoTC',
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: typeColor,
          ),
        ),
      ],
    );
  }
}

class _EffectSection extends StatelessWidget {
  final String title;
  final List<String> values;
  final Color labelColor;
  final Color accentColor;

  const _EffectSection({
    required this.title,
    required this.values,
    required this.labelColor,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
      decoration: BoxDecoration(
        color: const Color(0xAA0A1F36),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accentColor.withValues(alpha: 0.55)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: accentColor,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontFamily: 'LXGWWenKaiMonoTC',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: labelColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (values.isEmpty)
            const Text(
              '—',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white54,
                fontWeight: FontWeight.w600,
              ),
            )
          else
            Wrap(
              alignment: WrapAlignment.start,
              runAlignment: WrapAlignment.start,
              spacing: 8,
              runSpacing: 8,
              children: values
                  .map(
                    (value) => Chip(
                      avatar: Image.asset(
                        pokemonTypeIconAsset(value),
                        width: 18,
                        height: 18,
                        fit: BoxFit.contain,
                      ),
                      label: Text(
                        value,
                        style: TextStyle(
                          fontFamily: 'LXGWWenKaiMonoTC',
                          color: pokemonTypeColor(value),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      backgroundColor: const Color(0xAA0A1F36),
                      side: BorderSide(color: pokemonTypeColor(value)),
                      visualDensity: VisualDensity.compact,
                    ),
                  )
                  .toList(),
            ),
        ],
      ),
    );
  }
}
