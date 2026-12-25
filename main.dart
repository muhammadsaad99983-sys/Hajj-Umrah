import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'home_screen.dart';
import 'strings.dart';

void main() {
  runApp(const AasanHajjApp());
}

class AasanHajjApp extends StatelessWidget {
  const AasanHajjApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: appLang,
      builder: (context, lang, _) {
        return MaterialApp(
          // A new key on language change rebuilds the whole app in the new language.
          key: ValueKey<String>(lang),
          title: 'آسان حج و عمرہ',
          debugShowCheckedModeBanner: false,
          locale: Locale(lang),
          supportedLocales: const [Locale('ur'), Locale('en'), Locale('ar')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: const Color(0xFF0B6B4F),
          ),
          home: HomeScreen(),
        );
      },
    );
  }
}
