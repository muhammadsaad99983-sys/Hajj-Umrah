import 'package:flutter/material.dart';

const String kKaabaFolderTitle = 'خانہ کعبہ';

/// Shows the labelled Kaaba diagram. Pinch with two fingers to zoom.
class KaabaDiagramScreen extends StatelessWidget {
  const KaabaDiagramScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text(kKaabaFolderTitle)),
        body: Column(
          children: [
            Expanded(
              child: InteractiveViewer(
                minScale: 1,
                maxScale: 4,
                child: Center(
                  child: Image(
                    image: const AssetImage('assets/kaaba_diagram.jpg'),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                'تصویر کو دو انگلیوں سے بڑا کر کے دیکھ سکتے ہیں',
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
