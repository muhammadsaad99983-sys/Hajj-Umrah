import 'package:flutter/material.dart';

import 'ads_banner.dart';
import 'kaaba_diagram_screen.dart';
import 'kaaba_painter.dart';
import 'strings.dart';
import 'umrah_steps.dart';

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
              // Big Kaaba picture
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: CustomPaint(
                    painter: const KaabaPainter(),
                    child: const SizedBox.expand(),
                  ),
                ),
              ),
              // Folders below the picture
              _FolderCard(
                title: kFolderTitle,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const UmrahFolderScreen()),
                ),
              ),
              const SizedBox(height: 12),
              _FolderCard(
                title: kKaabaFolderTitle,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const KaabaDiagramScreen()),
                ),
              ),
              const SizedBox(height: 16),
              // Advertisement banner
              const AdBanner(),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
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
        elevation: 4,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: Row(
              children: [
                const Icon(Icons.folder, size: 48, color: Color(0xFFC9A227)),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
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
