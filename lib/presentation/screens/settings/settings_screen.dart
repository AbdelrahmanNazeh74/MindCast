import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../l10n/app_localizations.dart';
import '../../providers/settings_provider.dart';
import '../../../core/utils/notification_service.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final settings = ref.watch(settingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settings),
      ),
      body: ListView(
        children: [
          SwitchListTile(
            title: Text(l10n.darkMode),
            value: settings.themeMode == ThemeMode.dark,
            onChanged: (value) {
              ref.read(settingsProvider.notifier).toggleTheme();
            },
          ),
          ListTile(
            title: Text(l10n.language),
            trailing: DropdownButton<String>(
              value: settings.locale.languageCode,
              items: const [
                DropdownMenuItem(value: 'en', child: Text('English')),
                DropdownMenuItem(value: 'ar', child: Text('العربية')),
              ],
              onChanged: (value) {
                if (value != null) {
                  ref.read(settingsProvider.notifier).setLocale(value);
                }
              },
            ),
          ),
          ListTile(
            title: const Text('Simulate Notification'),
            trailing: const Icon(Icons.notifications),
            onTap: () async {
              final service = NotificationService();
              await service.init();
              await service.showNotification(
                id: 1,
                title: 'Welcome to MindCast!',
                body: 'Thanks for exploring the new settings.',
              );
            },
          )
        ],
      ),
    );
  }
}
