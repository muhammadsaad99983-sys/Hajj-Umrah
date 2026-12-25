import 'package:flutter/material.dart';

import 'strings.dart';

/// Tawaf round counter: counts 0 to 7 and never goes past 7.
class TawafScreen extends StatefulWidget {
  const TawafScreen({super.key});

  @override
  State<TawafScreen> createState() => _TawafScreenState();
}

class _TawafScreenState extends State<TawafScreen> {
  static const int _total = 7;
  int _rounds = 0;

  void _add() {
    if (_rounds < _total) setState(() => _rounds++);
  }

  void _undo() {
    if (_rounds > 0) setState(() => _rounds--);
  }

  void _reset() => setState(() => _rounds = 0);

  @override
  Widget build(BuildContext context) {
    final bool done = _rounds == _total;

    return Scaffold(
      appBar: AppBar(title: Text(tr('tile_tawaf'))),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 220,
                height: 220,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: _rounds / _total,
                      strokeWidth: 12,
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$_rounds',
                          style: const TextStyle(
                            fontSize: 56,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(tr('tawaf_of')),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              if (done)
                Text(
                  tr('tawaf_done'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton(
                  onPressed: done ? null : _add,
                  child: Text(tr('tawaf_plus')),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _rounds == 0 ? null : _undo,
                      child: Text(tr('tawaf_undo')),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _reset,
                      child: Text(tr('tawaf_reset')),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
