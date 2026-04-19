import 'package:flutter/material.dart';

import '../models/pokemon_detail.dart';
import '../utils/type_color.dart';
import '../utils/type_icon.dart';

class DetailInfoTab extends StatelessWidget {
  const DetailInfoTab({super.key, required this.detail});

  final PokemonDetail detail;

  @override
  Widget build(BuildContext context) {
    final weaknesses = detail.weaknesses;

    return Column(
      children: [
        _HeroCard(detail: detail),
        const SizedBox(height: 12),
        Card(
          elevation: 0,
          color: const Color(0xAA0E2A47),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0x445FA8FF)),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _SectionTitle(title: '基本資訊'),
                const SizedBox(height: 12),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _InfoPill(
                              label: '分類',
                              value: detail.classification,
                              accent: const Color(0xFF8CC8FF),
                            ),
                            const SizedBox(height: 10),
                            _InfoPill(
                              label: '身高(m)',
                              value: detail.height,
                              accent: const Color(0xFF79BCD7),
                            ),
                            const SizedBox(height: 10),
                            _InfoPill(
                              label: '體重(kg)',
                              value: detail.weight,
                              accent: const Color(0xFF8ED7AF),
                            ),
                            const SizedBox(height: 10),
                            _InfoPill(
                              label: '性別比例(男/女)',
                              value: detail.genderRatio,
                              accent: const Color(0xFFFFA8C8),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _InfoPill(
                              label: '特性',
                              value: detail.ability,
                              accent: const Color(0xFFAED8FF),
                            ),
                            const SizedBox(height: 10),
                            _InfoPill(
                              label: '隱藏特性',
                              value: detail.hiddenAbility,
                              accent: const Color(0xFFC6B6FF),
                            ),
                            const SizedBox(height: 10),
                            _InfoPill(
                              label: '型態',
                              value: detail.form,
                              accent: const Color(0xFFFFB793),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const _FieldLabel(label: '弱點屬性'),
                const SizedBox(height: 6),
                if (weaknesses.isEmpty)
                  const Text(
                    '-',
                    style: TextStyle(color: Colors.white70, fontSize: 15),
                  )
                else
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: weaknesses
                        .map((type) => _TypeBadge(type: type))
                        .toList(),
                  ),
                const SizedBox(height: 10),
                const _SectionTitle(title: '文字介紹'),
                const SizedBox(height: 6),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                  decoration: BoxDecoration(
                    color: const Color(0xAA0A1F36),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0x335FA8FF)),
                  ),
                  child: Text(
                    detail.description,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.detail});

  final PokemonDetail detail;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      color: const Color(0xAA0E2A47),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0x445FA8FF)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0x335FA8FF), Color(0x11000000)],
                ),
              ),
              child: detail.imageAsset.isEmpty
                  ? const Icon(Icons.image_not_supported, size: 42)
                  : Image.asset(detail.imageAsset, fit: BoxFit.contain),
            ),
            const SizedBox(height: 10),
            Text(
              detail.dexNo,
              style: const TextStyle(
                color: Colors.white60,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              detail.zhName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'LXGWWenKaiMonoTC',
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 24,
              ),
            ),
            Text(
              detail.enName,
              style: const TextStyle(color: Colors.white60, fontSize: 14),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: detail.types
                  .map((type) => _TypeBadge(type: type))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontFamily: 'LXGWWenKaiMonoTC',
        color: Color(0xFFFFCB05),
        fontSize: 17,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

class _TypeBadge extends StatelessWidget {
  const _TypeBadge({required this.type});

  final String type;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Image.asset(
        pokemonTypeIconAsset(type),
        width: 18,
        height: 18,
        fit: BoxFit.contain,
      ),
      label: Text(
        type,
        style: TextStyle(
          fontFamily: 'LXGWWenKaiMonoTC',
          color: pokemonTypeColor(type),
          fontWeight: FontWeight.w700,
          fontSize: 14,
        ),
      ),
      backgroundColor: const Color(0xAA0A1F36),
      side: BorderSide(color: pokemonTypeColor(type)),
      visualDensity: VisualDensity.compact,
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({
    required this.label,
    required this.value,
    required this.accent,
  });

  final String label;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
      decoration: BoxDecoration(
        color: const Color(0xAA0A1F36),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              color: accent,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: Colors.white70,
        fontSize: 14,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
