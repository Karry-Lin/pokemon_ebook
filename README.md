# Pokemon eBook

以寶可夢為主題的 Flutter 多頁面電子書 App，包含圖鑑總覽、進化圖譜、屬性相剋與詳情頁。

## 專案特色

- 圖鑑總覽：使用 `GridView.builder` 顯示卡片清單，支援一般/特殊型態篩選
- 進化圖譜：以家族分段顯示進化鏈與特殊型態，點擊可進入詳情
- 屬性相剋：使用可展開卡片呈現每個屬性的剋制與被剋制
- 詳情頁：`TabBar` 分頁為「基本資訊 / 種族值 / 招式大全」
  - 基本資訊：主視覺、屬性、弱點、能力與文字介紹
  - 種族值：長條圖 + 六維雷達圖
  - 招式大全：屬性圖示、分類與招式數值

## 使用技術

- Flutter + Material 3
- 自訂資料模型：`PokemonSummary`、`PokemonDetail`、`TypeEffectiveness`
- 靜態資料來源：`lib/data/*.dart`

## 專案結構

```text
lib/
  main.dart
  models/
    pokemon_summary.dart
    pokemon_detail.dart
    type_effectiveness.dart
  data/
    pokemon_summary_data.dart
    pokemon_detail_data.dart
    type_effectiveness_data.dart
  pages/
    pokedex_page.dart
    evolution_page.dart
    type_page.dart
    pokemon_detail_page.dart
    detail_info_tab.dart
    detail_stats_tab.dart
    detail_moves_tab.dart
  utils/
    type_icon.dart
    type_color.dart
```

## 如何執行

1. 安裝 Flutter SDK
2. 在專案根目錄執行：

```bash
flutter pub get
flutter run
```

## 資源檔案

- 屬性圖示：`assets/attr/`
- 寶可夢圖片：`assets/images/`
- 字型：`assets/fonts/`
- 音樂：`assets/music/`

