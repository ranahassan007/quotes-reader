import 'package:flutter/material.dart';

import '../database/favourites_database.dart';
import '../models/quote.dart';
import '../theme/app_theme.dart';

class QuoteDetailScreen extends StatefulWidget {
  const QuoteDetailScreen({super.key, required this.quote});
  final Quote quote;

  @override
  State<QuoteDetailScreen> createState() => _QuoteDetailScreenState();
}

class _QuoteDetailScreenState extends State<QuoteDetailScreen> {
  bool _favourite = false;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final fav = await FavouritesDatabase.instance.isFavourite(widget.quote.id);
    if (!mounted) return;
    setState(() {
      _favourite = fav;
      _ready = true;
    });
  }

  Future<void> _toggle() async {
    if (_favourite) {
      await FavouritesDatabase.instance.remove(widget.quote.id);
    } else {
      await FavouritesDatabase.instance.add(widget.quote);
    }
    setState(() => _favourite = !_favourite);
  }

  @override
  Widget build(BuildContext context) {
    final quote = widget.quote;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quote'),
        actions: [
          if (_ready)
            IconButton(
              tooltip: _favourite ? 'Remove favourite' : 'Save favourite',
              onPressed: _toggle,
              icon: Icon(
                _favourite ? Icons.favorite : Icons.favorite_border,
                color: _favourite ? Colors.redAccent : QuoteColors.plum,
              ),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: QuoteColors.plum,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.format_quote, color: QuoteColors.cream, size: 36),
                const SizedBox(height: 12),
                Text(
                  quote.content,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    height: 1.4,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  '— ${quote.author}',
                  style: TextStyle(
                    color: QuoteColors.cream.withValues(alpha: 0.95),
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Tap the heart to save this quote in your local SQLite favourites.',
            style: TextStyle(color: QuoteColors.muted, height: 1.45),
          ),
        ],
      ),
    );
  }
}
