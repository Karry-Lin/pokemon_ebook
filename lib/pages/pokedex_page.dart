import 'package:flutter/material.dart';
import '../data/pokemon_summary_data.dart';
import '../models/pokedex_form_filter.dart';
import '../models/pokemon_summary.dart';
import 'pokemon_detail_page.dart';
import '../utils/type_icon.dart';

class PokedexPage extends StatefulWidget {
  const PokedexPage({super.key});
  @override
  State<PokedexPage> createState() => _PokedexPageState();
}

class _PokedexPageState extends State<PokedexPage> {
  PokedexFormFilter _selectedFilter = PokedexFormFilter.all; // 預設為顯示全部

  List<PokemonSummary> get _filteredList {
    switch (_selectedFilter) {
      case PokedexFormFilter.all:
        return pokemonSummaries;
      case PokedexFormFilter.normal:
        return pokemonSummaries.where((p) => !_isSpecialForm(p)).toList();
      case PokedexFormFilter.special:
        return pokemonSummaries.where(_isSpecialForm).toList();
    }
  }

  // 判斷是否為特殊型態
  bool _isSpecialForm(PokemonSummary p) {
    return p.zhName.contains('超級') ||
        p.zhName.contains('超極巨') ||
        p.zhName.contains('阿羅拉');
  }

  // 篩選條件的文字標籤
  String _filterLabel(PokedexFormFilter filter) {
    switch (filter) {
      case PokedexFormFilter.all:
        return '全部';
      case PokedexFormFilter.normal:
        return '一般型態';
      case PokedexFormFilter.special:
        return '特殊型態';
    }
  }

  // 計算每個篩選條件的數量
  int _filterCount(PokedexFormFilter filter) {
    switch (filter) {
      case PokedexFormFilter.all:
        return pokemonSummaries.length;
      case PokedexFormFilter.normal:
        return pokemonSummaries.where((p) => !_isSpecialForm(p)).length;
      case PokedexFormFilter.special:
        return pokemonSummaries.where(_isSpecialForm).length;
    }
  }

  Widget _buildFilterChip({required PokedexFormFilter filter}) {
    final isSelected = _selectedFilter == filter;
    return ChoiceChip(
      label: Text('${_filterLabel(filter)} (${_filterCount(filter)})'),
      selected: isSelected,
      showCheckmark: false,
      selectedColor: const Color(0xFFFFCB05),
      backgroundColor: const Color(0xAA0A1F36),
      side: BorderSide(
        color: isSelected
            ? const Color(0xFFFFCB05)
            : const Color(0x445FA8FF),
      ),
      labelStyle: TextStyle(
        fontWeight: FontWeight.w700,
        color: isSelected ? const Color(0xFF0A1A2D) : Colors.white70,
      ),
      onSelected: (_) {
        setState(() {
          _selectedFilter = filter;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filters = PokedexFormFilter.values;
    final list = _filteredList;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        children: [
          const SizedBox(height: 8),
          SizedBox(
            height: 44,
            child: Center(
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  for (final filter in filters)
                    _buildFilterChip(filter: filter),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(0, 4, 0, 12),
              itemCount: list.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, index) {
                final p = list[index];
                return Card(
                  clipBehavior: Clip.antiAlias,
                  elevation: 0,
                  color: const Color(0xAA0E2A47),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: const BorderSide(color: Color(0x445FA8FF)),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PokemonDetailPage(summary: p),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Image.asset(
                              p.imageAsset,
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '#${p.id}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.white60,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            p.zhName,
                            style: const TextStyle(
                              fontFamily: 'LXGWWenKaiMonoTC',
                              fontSize: 17,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            p.enName,
                            style: const TextStyle(
                              fontFamily: 'LexendDeca',
                              fontSize: 12,
                              color: Colors.white54,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            alignment: WrapAlignment.center,
                            children: p.types.map((type) {
                              return Image.asset(
                                pokemonTypeIconAsset(type),
                                width: 28,
                                height: 28,
                                fit: BoxFit.contain,
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
