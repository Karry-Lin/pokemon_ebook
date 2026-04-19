import 'package:flutter/material.dart';

import '../data/pokemon_detail_data.dart';
import '../models/pokemon_detail.dart';
import '../models/pokemon_summary.dart';
import 'detail_info_tab.dart';
import 'detail_moves_tab.dart';
import 'detail_stats_tab.dart';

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
            const Padding(
              padding: EdgeInsets.fromLTRB(12, 8, 12, 0),
              child: TabBar(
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
                    children: [DetailInfoTab(detail: _detail)],
                  ),
                  ListView(
                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 20),
                    children: [DetailStatsTab(stats: _detail.baseStats)],
                  ),
                  ListView(
                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 20),
                    children: [DetailMovesTab(moves: _detail.moves)],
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
