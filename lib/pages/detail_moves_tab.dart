import 'package:flutter/material.dart';

import '../models/pokemon_detail.dart';
import '../utils/type_color.dart';
import '../utils/type_icon.dart';

class DetailMovesTab extends StatelessWidget {
  const DetailMovesTab({super.key, required this.moves});

  final List<PokemonMove> moves;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: const Color(0xAA0E2A47),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0x445FA8FF)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SectionTitle(title: '招式大全'),
            const SizedBox(height: 10),
            if (moves.isEmpty)
              const Text('暫無招式資料', style: TextStyle(color: Colors.white60))
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: moves.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) => MoveTile(move: moves[index]),
              ),
          ],
        ),
      ),
    );
  }
}

class MoveTile extends StatelessWidget {
  const MoveTile({super.key, required this.move});

  final PokemonMove move;

  @override
  Widget build(BuildContext context) {
    final moveColor = pokemonTypeColor(move.type);

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: const Color(0xAA0A1F36),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: moveColor.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  move.name,
                  style: const TextStyle(
                    fontFamily: 'LXGWWenKaiMonoTC',
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _MoveTypeChip(type: move.type),
              const SizedBox(width: 6),
              _MoveCategoryChip(category: move.category),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
            decoration: BoxDecoration(
              color: const Color(0x22000000),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              move.description,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              _MoveMetaPill(
                label: '威力',
                value: move.power,
                tint: const Color(0xFFFFB86B),
              ),
              _MoveMetaPill(
                label: '命中',
                value: move.accuracy,
                tint: const Color(0xFF79BCD7),
              ),
              _MoveMetaPill(
                label: 'PP',
                value: move.pp,
                tint: const Color(0xFF9BE564),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MoveTypeChip extends StatelessWidget {
  const _MoveTypeChip({required this.type});

  final String type;

  @override
  Widget build(BuildContext context) {
    final color = pokemonTypeColor(type);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xAA0A1F36),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(pokemonTypeIconAsset(type), width: 16, height: 16),
          const SizedBox(width: 4),
          Text(
            type,
            style: TextStyle(
              color: color,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _MoveCategoryChip extends StatelessWidget {
  const _MoveCategoryChip({required this.category});

  final String category;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xAA0A1F36),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0x66B5CCFF)),
      ),
      child: Text(
        category,
        style: const TextStyle(
          color: Color(0xFFD2E1FF),
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _MoveMetaPill extends StatelessWidget {
  const _MoveMetaPill({
    required this.label,
    required this.value,
    required this.tint,
  });

  final String label;
  final String value;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0x22000000),
        borderRadius: BorderRadius.circular(999),
      ),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '$label ',
              style: TextStyle(
                color: tint,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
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
