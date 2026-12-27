import 'package:flutter/material.dart';

import 'ads_banner.dart';
import 'content_folders.dart';
import 'hajj_steps.dart';
import 'kaaba_diagram_screen.dart';
import 'strings.dart';
import 'umrah_steps.dart';
import 'bab_us_salam.dart';
import 'ehram_tawaf_duas.dart';
import 'ziyarat_steps.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
            stops: [0.0, 0.55, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Kaaba photo
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: const Image(
                      image: AssetImage('assets/home_kaaba.jpg'),
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                ),
              ),
              // Folders
              _FolderCard(
                title: kFolderTitle,
                onTap: () => _open(context, const UmrahFolderScreen()),
              ),
              const SizedBox(height: 8),
              _FolderCard(
                title: kHajjFolderTitle,
                onTap: () => _open(
                  context,
                  const ContentFolderScreen(title: kHajjFolderTitle, items: kHajjSteps),
                ),
              ),
              const SizedBox(height: 8),
              _FolderCard(
                title: kMakkahZiyaratTitle,
                onTap: () => _open(
                  context,
                  const ContentFolderScreen(title: kMakkahZiyaratTitle, items: kMakkahZiyarat),
                ),
              ),
              const SizedBox(height: 8),
              _FolderCard(
                title: kMadinahZiyaratTitle,
                onTap: () => _open(
                  context,
                  const ContentFolderScreen(title: kMadinahZiyaratTitle, items: kMadinahZiyarat),
                ),
              ),
              const SizedBox(height: 8),
              _FolderCard(
                title: kBabFolderTitle,
                onTap: () => _open(
                  context,
                  const ContentFolderScreen(title: kBabFolderTitle, items: kBabItems),
                ),
              ),
              const SizedBox(height: 8),
              _FolderCard(
                title: kEhramDuasTitle,
                onTap: () => _open(
                  context,
                  const ContentFolderScreen(title: kEhramDuasTitle, items: kEhramDuas),
                ),
              ),
              const SizedBox(height: 8),
              _FolderCard(
                title: kDuasFolderTitle,
                onTap: () => _open(
                  context,
                  const ContentFolderScreen(title: kDuasFolderTitle, items: kDuas),
                ),
              ),
              const SizedBox(height: 8),
              _FolderCard(
                title: kPostsFolderTitle,
                onTap: () => _open(
                  context,
                  const ContentFolderScreen(title: kPostsFolderTitle, items: kPosts),
                ),
              ),
              const SizedBox(height: 8),
              _FolderCard(
                title: kKaabaFolderTitle,
                onTap: () => _open(context, const KaabaDiagramScreen()),
              ),
              const SizedBox(height: 12),
              // Advertisement banner
              const AdBanner(),
              const SizedBox(height: 6),
            ],
          ),
        ),
      ),
    );
  }

  void _open(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }
}

class _FolderCard extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _FolderCard({required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Material(
        color: Colors.white,
        elevation: 3,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                const Icon(Icons.folder, size: 36, color: Color(0xFFC9A227)),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0B3D2E),
                    ),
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
