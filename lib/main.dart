import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'pages/pokedex_page.dart';
import 'pages/evolution_page.dart';
import 'pages/type_page.dart';
import 'services/bgm_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await BgmService.instance.initAndPlay(); // 背景音樂

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pokemon eBook',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        fontFamily: 'LexendDeca',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFCB05),
          brightness: Brightness.dark,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF06162A), Color(0xFF0C2744), Color(0xFF081A2E)],
        ),
      ),
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: Colors.transparent,
            elevation: 0,
            scrolledUnderElevation: 0,
            systemOverlayStyle: const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.light,
              statusBarBrightness: Brightness.dark,
            ),
            title: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.catching_pokemon, color: Color(0xFFFFCB05)),
                SizedBox(width: 8),
                Text(
                  'Pokemon eBook',
                  style: TextStyle(
                    fontFamily: 'Sekuya',
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(46),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
                child: TabBar(
                  dividerColor: Colors.transparent,
                  indicatorColor: const Color(0xFFFFCB05),
                  indicatorWeight: 3,
                  indicatorSize: TabBarIndicatorSize.label,
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.white70,
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                  overlayColor: const WidgetStatePropertyAll(
                    Colors.transparent,
                  ),
                  tabs: const [
                    Tab(text: '圖鑑總覽'),
                    Tab(text: '進化圖譜'),
                    Tab(text: '屬性相剋'),
                  ],
                ),
              ),
            ),
          ),
          body: const TabBarView(
            children: [PokedexPage(), EvolutionPage(), TypePage()],
          ),
        ),
      ),
    );
  }
}
