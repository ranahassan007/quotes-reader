import 'package:flutter/material.dart';

import 'screens/quotes_list_screen.dart';
import 'services/settings_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SettingsService.instance.load();
  runApp(const QuotesReaderApp());
}

class QuotesReaderApp extends StatelessWidget {
  const QuotesReaderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quotes Reader',
      debugShowCheckedModeBanner: false,
      theme: buildQuoteTheme(),
      home: const QuotesListScreen(),
    );
  }
}
