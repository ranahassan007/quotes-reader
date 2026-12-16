import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class HowToUseScreen extends StatelessWidget {
  const HowToUseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('How to use')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: const [
          _Step(
            number: '1',
            title: 'Browse the list',
            body: 'Quotes load from a public API and appear in a scrollable list.',
          ),
          _Step(
            number: '2',
            title: 'Open a detail page',
            body: 'Tap any quote to read it full-screen on the detail page.',
          ),
          _Step(
            number: '3',
            title: 'Pull to refresh',
            body: 'Pull down on the list to fetch a fresh batch from the API.',
          ),
          _Step(
            number: '4',
            title: 'Save favourites',
            body: 'Tap the heart to store a quote in the local SQLite favourites database.',
          ),
          _Step(
            number: '5',
            title: 'Revisit favourites',
            body: 'Open Favourites from the app bar or drawer anytime — even offline.',
          ),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.number, required this.title, required this.body});
  final String number;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: QuoteColors.plum,
            foregroundColor: QuoteColors.cream,
            child: Text(number, style: const TextStyle(fontWeight: FontWeight.w800)),
          ),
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
