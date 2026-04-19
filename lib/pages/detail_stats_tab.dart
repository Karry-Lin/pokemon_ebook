import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/pokemon_detail.dart';

class DetailStatsTab extends StatelessWidget {
  const DetailStatsTab({super.key, required this.stats});

  final PokemonBaseStats stats;

  int _toInt(String value) => int.tryParse(value) ?? 0;

  @override
  Widget build(BuildContext context) {
    final hp = _toInt(stats.hp);
    final attack = _toInt(stats.attack);
    final defense = _toInt(stats.defense);
    final spAttack = _toInt(stats.spAttack);
    final spDefense = _toInt(stats.spDefense);
    final speed = _toInt(stats.speed);
    final total = hp + attack + defense + spAttack + spDefense + speed;

    final statMap = {
      'HP': hp,
      '攻擊': attack,
      '防禦': defense,
      '特攻': spAttack,
      '特防': spDefense,
      '速度': speed,
    };
    final sorted = statMap.entries.toList()..sort((a, b) => b.value - a.value);
    final topStat = sorted.first;
    final lowStat = sorted.last;

    return Card(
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
            Row(
              children: [
                const Text(
                  'BST 總和',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xAA0A1F36),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '$total',
                    style: const TextStyle(
                      color: Color(0xFFFFCB05),
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
              decoration: BoxDecoration(
                color: const Color(0xAA0A1F36),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0x335FA8FF)),
              ),
              child: SizedBox(
                height: 210,
                child: Center(
                  child: _HexRadarChart(
                    values: [hp, attack, defense, spAttack, spDefense, speed],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _StatSummaryCard(
                    title: '最高能力',
                    value: '${topStat.key} ${topStat.value}',
                    color: const Color(0xFF6BCBFF),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _StatSummaryCard(
                    title: '最低能力',
                    value: '${lowStat.key} ${lowStat.value}',
                    color: const Color(0xFFFFA8C8),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _StatBar(label: 'HP', value: hp, color: const Color(0xFFFF6B6B)),
            const SizedBox(height: 10),
            _StatBar(label: '攻擊', value: attack, color: const Color(0xFFFFB86B)),
            const SizedBox(height: 10),
            _StatBar(label: '防禦', value: defense, color: const Color(0xFFFFE66D)),
            const SizedBox(height: 10),
            _StatBar(label: '特攻', value: spAttack, color: const Color(0xFF6BCBFF)),
            const SizedBox(height: 10),
            _StatBar(label: '特防', value: spDefense, color: const Color(0xFF9BE564)),
            const SizedBox(height: 10),
            _StatBar(label: '速度', value: speed, color: const Color(0xFFC59BFF)),
          ],
        ),
      ),
    );
  }
}

class _HexRadarChart extends StatelessWidget {
  const _HexRadarChart({required this.values});

  final List<int> values;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size.square(170),
      painter: _HexRadarPainter(values: values),
    );
  }
}

class _HexRadarPainter extends CustomPainter {
  _HexRadarPainter({required this.values});

  final List<int> values;
  static const _labels = ['HP', '攻擊', '防禦', '特攻', '特防', '速度'];

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) * 0.42;
    const levels = 5;
    const maxBaseStat = 255.0;

    final gridPaint = Paint()
      ..color = const Color(0x335FA8FF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (int level = 1; level <= levels; level++) {
      final r = radius * (level / levels);
      final path = Path();
      for (int i = 0; i < 6; i++) {
        final angle = -math.pi / 2 + i * (2 * math.pi / 6);
        final p = Offset(
          center.dx + r * math.cos(angle),
          center.dy + r * math.sin(angle),
        );
        if (i == 0) {
          path.moveTo(p.dx, p.dy);
        } else {
          path.lineTo(p.dx, p.dy);
        }
      }
      path.close();
      canvas.drawPath(path, gridPaint);
    }

    for (int i = 0; i < 6; i++) {
      final angle = -math.pi / 2 + i * (2 * math.pi / 6);
      final p = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      canvas.drawLine(center, p, gridPaint);

      final labelPos = Offset(
        center.dx + (radius + 18) * math.cos(angle),
        center.dy + (radius + 18) * math.sin(angle),
      );
      final tp = TextPainter(
        text: TextSpan(
          text: _labels[i],
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(
        canvas,
        Offset(labelPos.dx - tp.width / 2, labelPos.dy - tp.height / 2),
      );
    }

    final valuePath = Path();
    for (int i = 0; i < 6; i++) {
      final angle = -math.pi / 2 + i * (2 * math.pi / 6);
      final v = i < values.length ? values[i].toDouble() : 0;
      final ratio = (v / maxBaseStat).clamp(0.0, 1.0);
      final r = radius * ratio;
      final p = Offset(
        center.dx + r * math.cos(angle),
        center.dy + r * math.sin(angle),
      );
      if (i == 0) {
        valuePath.moveTo(p.dx, p.dy);
      } else {
        valuePath.lineTo(p.dx, p.dy);
      }
    }
    valuePath.close();

    final fillPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0x886BCBFF), Color(0x88C59BFF)],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.fill;
    final strokePaint = Paint()
      ..color = const Color(0xFFB9D6FF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawPath(valuePath, fillPaint);
    canvas.drawPath(valuePath, strokePaint);
  }

  @override
  bool shouldRepaint(covariant _HexRadarPainter oldDelegate) {
    if (oldDelegate.values.length != values.length) return true;
    for (int i = 0; i < values.length; i++) {
      if (oldDelegate.values[i] != values[i]) return true;
    }
    return false;
  }
}

class _StatSummaryCard extends StatelessWidget {
  const _StatSummaryCard({
    required this.title,
    required this.value,
    required this.color,
  });

  final String title;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
      decoration: BoxDecoration(
        color: const Color(0xAA0A1F36),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBar extends StatelessWidget {
  const _StatBar({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    const maxBaseStat = 255.0;
    final ratio = (value / maxBaseStat).clamp(0.0, 1.0);

    return Row(
      children: [
        SizedBox(
          width: 44,
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Stack(
            children: [
              Container(
                height: 12,
                decoration: BoxDecoration(
                  color: const Color(0x33000000),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              FractionallySizedBox(
                widthFactor: ratio,
                child: Container(
                  height: 12,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [color.withValues(alpha: 0.7), color],
                    ),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 34,
          child: Text(
            '$value',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: color,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}
