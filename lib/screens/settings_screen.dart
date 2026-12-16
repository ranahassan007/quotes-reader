import 'package:flutter/material.dart';

import '../services/settings_service.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _settings = SettingsService.instance;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await _settings.load();
    setState(() => _ready = true);
  }

  Future<void> _persist() async {
    await _settings.save();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Settings saved')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Fetch limit: ${_settings.fetchLimit}'),
                  subtitle: Slider(
                    value: _settings.fetchLimit.toDouble(),
                    min: 10,
                    max: 50,
                    divisions: 8,
                    label: '${_settings.fetchLimit}',
                    activeColor: QuoteColors.plum,
                    onChanged: (v) {
                      setState(() => _settings.fetchLimit = v.round());
                    },
                    onChangeEnd: (_) => _persist(),
                  ),
                ),
                SwitchListTile(
                  title: const Text('Open favourites first'),
                  subtitle: const Text('Show saved quotes when the app starts'),
                  value: _settings.openFavouritesFirst,
                  activeColor: QuoteColors.plum,
                  onChanged: (v) async {
                    setState(() => _settings.openFavouritesFirst = v);
                    await _persist();
                  },
                ),
              ],
            ),
    );
  }
}
