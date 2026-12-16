import 'package:flutter/material.dart';

import '../database/favourites_database.dart';
import '../models/quote.dart';
import '../theme/app_theme.dart';
import 'quote_detail_screen.dart';

class FavouritesScreen extends StatefulWidget {
  const FavouritesScreen({super.key});

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  late Future<List<Quote>> _future;

  @override
  void initState() {
    super.initState();
    _future = FavouritesDatabase.instance.getAll();
  }

  Future<void> _refresh() async {
    setState(() {
      _future = FavouritesDatabase.instance.getAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favourites'),
        actions: [
          IconButton(
            tooltip: 'Clear all',
            onPressed: () async {
              final ok = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Clear favourites?'),
                  content: const Text('Remove every saved quote from SQLite.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text('Cancel'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text('Clear'),
                    ),
                  ],
                ),
              );
              if (ok == true) {
                await FavouritesDatabase.instance.clear();
                await _refresh();
              }
            },
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: FutureBuilder<List<Quote>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final quotes = snapshot.data ?? [];
          if (quotes.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Text(
                  'No favourites yet.\nOpen a quote and tap the heart.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: QuoteColors.muted, height: 1.5),
                ),
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              itemCount: quotes.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final quote = quotes[index];
                return ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: QuoteColors.plum.withValues(alpha: 0.12)),
                  ),
                  tileColor: Colors.white.withValues(alpha: 0.9),
                  title: Text(
                    quote.content,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(quote.author),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => QuoteDetailScreen(quote: quote),
                      ),
                    );
                    await _refresh();
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
