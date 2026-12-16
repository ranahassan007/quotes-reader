import 'package:flutter/material.dart';

import '../database/favourites_database.dart';
import '../models/quote.dart';
import '../services/quotes_service.dart';
import '../services/settings_service.dart';
import '../theme/app_theme.dart';
import '../widgets/app_drawer.dart';
import '../widgets/brand_logo.dart';
import 'favourites_screen.dart';
import 'quote_detail_screen.dart';

enum _UiState { loading, ready, error }

class QuotesListScreen extends StatefulWidget {
  const QuotesListScreen({super.key});

  @override
  State<QuotesListScreen> createState() => _QuotesListScreenState();
}

class _QuotesListScreenState extends State<QuotesListScreen> {
  final _settings = SettingsService.instance;
  final _api = QuotesService.instance;
  final _favDb = FavouritesDatabase.instance;

  _UiState _state = _UiState.loading;
  List<Quote> _quotes = [];
  final Set<String> _favouriteIds = {};
  String? _error;

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    await _settings.load();
    if (_settings.openFavouritesFirst && mounted) {
      await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const FavouritesScreen()),
      );
    }
    await _load();
  }

  Future<void> _reloadSettings() async {
    await _settings.load();
  }

  Future<void> _load() async {
    setState(() {
      _state = _UiState.loading;
      _error = null;
    });
    try {
      final quotes = await _api.fetchQuotes(limit: _settings.fetchLimit);
      final favs = await _favDb.getAll();
      if (!mounted) return;
      setState(() {
        _quotes = quotes;
        _favouriteIds
          ..clear()
          ..addAll(favs.map((q) => q.id));
        _state = _UiState.ready;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _state = _UiState.error;
      });
    }
  }

  Future<void> _toggleFavourite(Quote quote) async {
    if (_favouriteIds.contains(quote.id)) {
      await _favDb.remove(quote.id);
      setState(() => _favouriteIds.remove(quote.id));
    } else {
      await _favDb.add(quote);
      setState(() => _favouriteIds.add(quote.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(onSettingsChanged: _reloadSettings),
      appBar: AppBar(
        title: const Row(
          children: [
            BrandIconMark(size: 28),
            SizedBox(width: 10),
            Text('Quotes Reader', style: TextStyle(fontWeight: FontWeight.w800)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Favourites',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavouritesScreen()),
              ).then((_) => _load());
            },
            icon: const Icon(Icons.favorite_outline),
          ),
        ],
      ),
      body: SafeArea(child: _body()),
    );
  }

  Widget _body() {
    switch (_state) {
      case _UiState.loading:
        return const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Loading quotes…', style: TextStyle(color: QuoteColors.muted)),
            ],
          ),
        );
      case _UiState.error:
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: QuoteColors.muted),
              const SizedBox(height: 16),
              const Text(
                'Could not load quotes',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: QuoteColors.plum,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _error ?? 'Unknown error',
                textAlign: TextAlign.center,
                style: const TextStyle(color: QuoteColors.muted, height: 1.4),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _load,
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
            ],
          ),
        );
      case _UiState.ready:
        return RefreshIndicator(
          onRefresh: _load,
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            itemCount: _quotes.length + 1,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              if (index == 0) {
                return const Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: Text(
                    'LIST · DETAIL · PULL-TO-REFRESH · FAVOURITES',
                    style: TextStyle(
                      color: QuoteColors.muted,
                      letterSpacing: 1.1,
                      fontWeight: FontWeight.w700,
                      fontSize: 11,
                    ),
                  ),
                );
              }
              final quote = _quotes[index - 1];
              final fav = _favouriteIds.contains(quote.id);
              return Material(
                color: Colors.white.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => QuoteDetailScreen(quote: quote),
                      ),
                    );
                    await _load();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                quote.content,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  height: 1.35,
                                  color: QuoteColors.ink,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '— ${quote.author}',
                                style: const TextStyle(
                                  color: QuoteColors.muted,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: fav ? 'Remove favourite' : 'Add favourite',
                          onPressed: () => _toggleFavourite(quote),
                          icon: Icon(
                            fav ? Icons.favorite : Icons.favorite_border,
                            color: fav ? Colors.redAccent : QuoteColors.plum,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
    }
  }
}
