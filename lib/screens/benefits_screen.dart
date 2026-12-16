import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class BenefitsScreen extends StatelessWidget {
  const BenefitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Benefits')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: const [
          _Benefit(
            icon: Icons.list_alt,
            title: 'List → detail navigation',
            body: 'Master pushing a detail route with a selected model object.',
          ),
          _Benefit(
            icon: Icons.refresh,
            title: 'Pull-to-refresh',
            body: 'RefreshIndicator is a standard mobile pattern for API feeds.',
          ),
          _Benefit(
            icon: Icons.favorite,
            title: 'Local favourites',
            body: 'SQLite stores liked quotes so they survive restarts without a backend account.',
          ),
          _Benefit(
            icon: Icons.cloud_download,
            title: 'HTTP + JSON parsing',
            body: 'Fetch DummyJSON quotes and map fields into a typed Quote model.',
          ),
        ],
      ),
    );
  }
}

class _Benefit extends StatelessWidget {
  const _Benefit({required this.icon, required this.title, required this.body});
  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: QuoteColors.plum, size: 28),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: QuoteColors.plum,
                  ),
                ),
                const SizedBox(height: 4),
                Text(body, style: const TextStyle(color: QuoteColors.muted, height: 1.45)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
