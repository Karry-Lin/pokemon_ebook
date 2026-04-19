import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../data/pokemon_detail_data.dart';
import '../models/pokemon_detail.dart';
import '../models/pokemon_summary.dart';
import '../utils/type_color.dart';
import '../utils/type_icon.dart';

class PokemonDetailPage extends StatefulWidget {
  const PokemonDetailPage({super.key, required this.summary});

  final PokemonSummary summary;

  @override
  State<PokemonDetailPage> createState() => _PokemonDetailPageState();
}

class _PokemonDetailPageState extends State<PokemonDetailPage> {
  late final PokemonDetail _detail;

  @override
  void initState() {
    super.initState();
    _detail = pokemonDetailOf(widget.summary);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFF081A2E),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          title: Text(widget.summary.zhName),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
              child: const TabBar(
                dividerColor: Colors.transparent,
                indicatorColor: Color(0xFFFFCB05),
                indicatorWeight: 3,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white60,
                tabs: [
                  Tab(text: '基本資訊'),
                  Tab(text: '種族值'),
                  Tab(text: '招式大全'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  ListView(
                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 20),
                    children: [
                      _HeroCard(detail: _detail),
                      const SizedBox(height: 12),
                      _InfoCard(detail: _detail),
                    ],
                  ),
                  ListView(
                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 20),
                    children: [_StatsCard(stats: _detail.baseStats)],
                  ),
                  ListView(
                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 20),
                    children: [_MoveCard(moves: _detail.moves)],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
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

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.detail});

  final PokemonDetail detail;

  @override
  Widget build(BuildContext context) {
    final weaknesses = detail.weaknesses;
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
            const _SectionTitle(title: '基本資訊'),
            const SizedBox(height: 12),
            Column(
              children: [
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
              ],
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
    );
  }
}

class _StatsCard extends StatelessWidget {
  const _StatsCard({required this.stats});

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
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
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
            _StatBar(
              label: '攻擊',
              value: attack,
              color: const Color(0xFFFFB86B),
            ),
            const SizedBox(height: 10),
            _StatBar(
              label: '防禦',
              value: defense,
              color: const Color(0xFFFFE66D),
            ),
            const SizedBox(height: 10),
            _StatBar(
              label: '特攻',
              value: spAttack,
              color: const Color(0xFF6BCBFF),
            ),
            const SizedBox(height: 10),
            _StatBar(
              label: '特防',
              value: spDefense,
              color: const Color(0xFF9BE564),
            ),
            const SizedBox(height: 10),
            _StatBar(label: '速度', value: speed, color: const Color(0xFFC59BFF)),
          ],
        ),
      ),
    );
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

class _MoveCard extends StatelessWidget {
  const _MoveCard({required this.moves});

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
