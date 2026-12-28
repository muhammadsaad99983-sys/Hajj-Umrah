import 'package:flutter/material.dart';

import 'ads_banner.dart';
import 'bab_us_salam.dart';
import 'content_folders.dart';
import 'ehram_tawaf_duas.dart';
import 'hajj_steps.dart';
import 'kaaba_diagram_screen.dart';
import 'strings.dart';
import 'umrah_steps.dart';
import 'ziyarat_steps.dart';

class _Folder {
  final String title;
  final IconData icon;
  final List<Color> colors;
  final Widget Function() page;

  const _Folder(this.title, this.icon, this.colors, this.page);
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  List<_Folder> get _folders => [
        _Folder(
          kFolderTitle,
          Icons.route,
          const [Color(0xFF0B6B4F), Color(0xFF2E9D78)],
          () => const UmrahFolderScreen(),
        ),
        _Folder(
          kHajjFolderTitle,
          Icons.public,
          const [Color(0xFF7A4B12), Color(0xFFC9A227)],
          () => const ContentFolderScreen(title: kHajjFolderTitle, items: kHajjSteps),
        ),
        _Folder(
          kEhramDuasTitle,
          Icons.favorite,
          const [Color(0xFF1F4E79), Color(0xFF3F8EC9)],
          () => const ContentFolderScreen(title: kEhramDuasTitle, items: kEhramDuas),
        ),
        _Folder(
          kDuasFolderTitle,
          Icons.auto_stories,
          const [Color(0xFF5B2C6F), Color(0xFF9B59B6)],
          () => const ContentFolderScreen(title: kDuasFolderTitle, items: kDuas),
        ),
        _Folder(
          kPostsFolderTitle,
          Icons.article,
          const [Color(0xFF8B2E2E), Color(0xFFD9534F)],
          () => const ContentFolderScreen(title: kPostsFolderTitle, items: kPosts),
        ),
        _Folder(
          kMakkahZiyaratTitle,
          Icons.place,
          const [Color(0xFF0E5A5A), Color(0xFF1ABC9C)],
          () => const ContentFolderScreen(title: kMakkahZiyaratTitle, items: kMakkahZiyarat),
        ),
        _Folder(
          kMadinahZiyaratTitle,
          Icons.mosque_outlined,
          const [Color(0xFF2C3E50), Color(0xFF5D7B99)],
          () => const ContentFolderScreen(title: kMadinahZiyaratTitle, items: kMadinahZiyarat),
        ),
        _Folder(
          kBabFolderTitle,
          Icons.meeting_room,
          const [Color(0xFF6B4E16), Color(0xFFB8860B)],
          () => const ContentFolderScreen(title: kBabFolderTitle, items: kBabItems),
        ),
        _Folder(
          kKaabaFolderTitle,
          Icons.image,
          const [Color(0xFF0B3D2E), Color(0xFF1B6B52)],
          () => const KaabaDiagramScreen(),
        ),
      ];

  @override
  Widget build(BuildContext context) {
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
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0B3D2E), Color(0xFF1B6B52), Color(0xFFE2EFE8)],
            stops: [0.0, 0.35, 1.0],
          ),
        ),
        child: SafeArea(
          child: _index == 0 ? _homeBody() : _filesBody(),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'ہوم',
          ),
          NavigationDestination(
            icon: Icon(Icons.folder_outlined),
            selectedIcon: Icon(Icons.folder),
            label: 'فائلیں',
          ),
        ],
      ),
    );
  }

  // Home: Kaaba photo (whole picture visible), then folders, then ad.
  Widget _homeBody() {
    return ListView(
      padding: const EdgeInsets.only(top: 12, bottom: 8),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              color: Colors.black,
              height: 240,
              child: const Image(
                image: AssetImage('assets/home_kaaba.jpg'),
                fit: BoxFit.contain,
                width: double.infinity,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        for (final f in _folders) _FolderTile(folder: f),
        const SizedBox(height: 12),
        const AdBanner(),
        const SizedBox(height: 6),
      ],
    );
  }

  // Files: only the folders list.
  Widget _filesBody() {
    return ListView(
      padding: const EdgeInsets.only(top: 12, bottom: 8),
      children: [
        for (final f in _folders) _FolderTile(folder: f),
      ],
    );
  }
}

class _FolderTile extends StatelessWidget {
  final _Folder folder;

  const _FolderTile({required this.folder});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => folder.page()),
          ),
          child: Ink(
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: folder.colors),
              borderRadius: BorderRadius.circular(18),
              boxShadow: const [
                BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      color: Color(0x33FFFFFF),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(folder.icon, color: Colors.white, size: 26),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      folder.title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const Icon(Icons.chevron_left, color: Colors.white),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
