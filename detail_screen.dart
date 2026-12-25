import 'package:flutter/material.dart';

import 'strings.dart';

/// Placeholder page for a tile. Replace the body with real content later.
class DetailScreen extends StatelessWidget {
  final String titleKey;

  const DetailScreen({super.key, required this.titleKey});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr(titleKey))),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            tr('content_soon'),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ),
    );
  }
}
