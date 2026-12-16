import 'package:flutter/material.dart';

import '../screens/about_screen.dart';
import '../screens/benefits_screen.dart';
import '../screens/favourites_screen.dart';
import '../screens/how_to_use_screen.dart';
import '../screens/settings_screen.dart';
import '../theme/app_theme.dart';
import 'brand_logo.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, this.onSettingsChanged});
  final VoidCallback? onSettingsChanged;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: QuoteColors.plum),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const BrandIconMark(size: 56),
                  const SizedBox(height: 12),
                  const Text(
                    'Quotes Reader',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'by RHproductions',
                    style: TextStyle(
                      color: QuoteColors.cream.withValues(alpha: 0.95),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            _item(context, Icons.format_quote, 'Quotes', () {
              Navigator.pop(context);
            }),
            _item(context, Icons.favorite_outline, 'Favourites', () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavouritesScreen()),
              );
            }),
            _item(context, Icons.settings_outlined, 'Settings', () async {
              Navigator.pop(context);
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
              onSettingsChanged?.call();
            }),
            const Divider(),
            _item(context, Icons.menu_book_outlined, 'How to use', () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HowToUseScreen()),
              );
            }),
            _item(context, Icons.lightbulb_outline, 'Benefits', () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const BenefitsScreen()),
              );
            }),
            _item(context, Icons.info_outline, 'About', () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AboutScreen()),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _item(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Icon(icon, color: QuoteColors.plum),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      onTap: onTap,
    );
  }
}
