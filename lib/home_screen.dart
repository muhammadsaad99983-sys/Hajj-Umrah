import 'package:flutter/material.dart';

import 'detail_screen.dart';
import 'strings.dart';
import 'tawaf_screen.dart';

class _Tile {
  final String key;
  final IconData icon;
  final List<Color> colors;
  const _Tile(this.key, this.icon, this.colors);
}

const List<_Tile> _hajjTiles = [
  _Tile('tile_tawaf', Icons.loop, [Color(0xFF0B6B4F), Color(0xFF1B9C74)]),
  _Tile('tile_hajj_rites', Icons.account_balance, [Color(0xFF1565C0), Color(0xFF42A5F5)]),
  _Tile('tile_hajj_types', Icons.category, [Color(0xFF6A1B9A), Color(0xFFAB47BC)]),
  _Tile('tile_hajj_virtue', Icons.favorite, [Color(0xFFC62828), Color(0xFFEF5350)]),
  _Tile('tile_hajj_journey', Icons.flight, [Color(0xFF00695C), Color(0xFF26A69A)]),
  _Tile('tile_ihram_rules', Icons.warning_amber, [Color(0xFFEF6C00), Color(0xFFFFA726)]),
  _Tile('tile_hajj_wajibat', Icons.fact_check, [Color(0xFF283593), Color(0xFF5C6BC0)]),
  _Tile('tile_sacred_places', Icons.landscape, [Color(0xFF4E342E), Color(0xFF8D6E63)]),
];

const List<_Tile> _umrahTiles = [
  _Tile('tile_umrah_ihram', Icons.checkroom, [Color(0xFF0B6B4F), Color(0xFF1B9C74)]),
  _Tile('tile_umrah_rites', Icons.account_balance, [Color(0xFF1565C0), Color(0xFF42A5F5)]),
  _Tile('tile_umrah_virtue', Icons.favorite, [Color(0xFFC62828), Color(0xFFEF5350)]),
  _Tile('tile_umrah_process', Icons.directions_walk, [Color(0xFF00695C), Color(0xFF26A69A)]),
  _Tile('tile_umrah_fatwa', Icons.gavel, [Color(0xFF6A1B9A), Color(0xFFAB47BC)]),
  _Tile('tile_miqat', Icons.route, [Color(0xFFEF6C00), Color(0xFFFFA726)]),
  _Tile('tile_guide_video', Icons.ondemand_video, [Color(0xFF283593), Color(0xFF5C6BC0)]),
];

const List<_Tile> _homeTiles = [
  _Tile('tile_prayer', Icons.access_time, [Color(0xFF0B6B4F), Color(0xFF1B9C74)]),
  _Tile('tile_qibla', Icons.explore, [Color(0xFF1565C0), Color(0xFF42A5F5)]),
  _Tile('tile_currency', Icons.currency_exchange, [Color(0xFF00695C), Color(0xFF26A69A)]),
  _Tile('tile_duas', Icons.menu_book, [Color(0xFF6A1B9A), Color(0xFFAB47BC)]),
  _Tile('tile_holy', Icons.location_city, [Color(0xFF4E342E), Color(0xFF8D6E63)]),
  _Tile('tile_emergency', Icons.local_hospital, [Color(0xFFC62828), Color(0xFFEF5350)]),
  _Tile('tile_hotel', Icons.hotel, [Color(0xFF283593), Color(0xFF5C6BC0)]),
  _Tile('tile_checklist', Icons.checklist, [Color(0xFFEF6C00), Color(0xFFFFA726)]),
  _Tile('tile_live', Icons.live_tv, [Color(0xFF00695C), Color(0xFF26A69A)]),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 0 = Hajj, 1 = Home, 2 = Umrah
  int _index = 1;

  void _open(String key) {
    final Widget page =
        key == 'tile_tawaf' ? const TawafScreen() : DetailScreen(titleKey: key);
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final tiles = _index == 0 ? _hajjTiles : (_index == 2 ? _umrahTiles : _homeTiles);

    return Scaffold(
      appBar: AppBar(
        title: Text(tr('app')),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.translate),
            tooltip: tr('language'),
            onSelected: (value) => appLang.value = value,
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'ur', child: Text('اردو')),
              PopupMenuItem(value: 'en', child: Text('English')),
              PopupMenuItem(value: 'ar', child: Text('العربية')),
            ],
          ),
        ],
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(12),
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        children: [
          for (final tile in tiles)
            _TileCard(tile: tile, onTap: () => _open(tile.key)),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.airplanemode_active_outlined),
            selectedIcon: const Icon(Icons.airplanemode_active),
            label: tr('tab_hajj'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: tr('tab_home'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.stars_outlined),
            selectedIcon: const Icon(Icons.stars),
            label: tr('tab_umrah'),
          ),
        ],
      ),
    );
  }
}

class _TileCard extends StatelessWidget {
  final _Tile tile;
  final VoidCallback onTap;

  const _TileCard({required this.tile, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: LinearGradient(
              colors: tile.colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: const [
              BoxShadow(color: Color(0x33000000), blurRadius: 6, offset: Offset(0, 3)),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.white24,
                  child: Icon(tile.icon, size: 30, color: Colors.white),
                ),
                const SizedBox(height: 10),
                Text(
                  tr(tile.key),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
