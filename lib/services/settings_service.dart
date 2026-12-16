import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  SettingsService._();
  static final SettingsService instance = SettingsService._();

  int fetchLimit = 30;
  bool openFavouritesFirst = false;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    fetchLimit = prefs.getInt('limit') ?? 30;
    openFavouritesFirst = prefs.getBool('fav_first') ?? false;
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('limit', fetchLimit);
    await prefs.setBool('fav_first', openFavouritesFirst);
  }
}
