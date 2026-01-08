import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fat_app/l10n/app_localizations.dart';
import 'package:fat_app/presentation/blocs/language/language_bloc.dart';
import 'package:fat_app/presentation/blocs/language/language_event.dart';
import 'package:fat_app/presentation/blocs/language/language_state.dart';
import 'package:fat_app/presentation/blocs/theme/theme_bloc.dart';
import 'package:fat_app/presentation/blocs/theme/theme_state.dart';
import 'package:fat_app/presentation/blocs/theme/theme_event.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:fat_app/data/services/storage_service.dart';
import 'package:fat_app/data/services/notification_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final storage = context.read<StorageService>();
      setState(() {
        _notificationsEnabled = storage.areNotificationsEnabled();
      });
    });
  }

  Future<void> _toggleNotifications(bool value) async {
    final storage = context.read<StorageService>();
    await storage.setNotificationsEnabled(value);
    await NotificationService.setNotificationsEnabled(value);
    setState(() {
      _notificationsEnabled = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)?.settings ?? 'Paramètres'),
      ),
      body: ListView(
        children: <Widget>[
          // Section Langue
          Padding(
            padding: const EdgeInsets.only(left: 16.0, top: 16.0, bottom: 8.0),
            child: Text(
              'Préférences',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Column(
              children: [
                // Sélecteur de langue masqué
                // ListTile(
                //   leading: const Icon(Icons.language),
                //   title: Text(AppLocalizations.of(context)?.language ?? 'Langue'),
                //   trailing: const LanguageSwitcher(),
                // ),
                // const Divider(height: 1, indent: 16, endIndent: 16),
                BlocBuilder<ThemeBloc, ThemeState>(
                  builder: (context, themeState) {
                    return SwitchListTile(
                      secondary: const Icon(Icons.dark_mode),
                      title: const Text('Mode sombre'),
                      value: themeState is ThemeLoaded && themeState.isDarkMode,
                      onChanged: (bool value) {
                        context.read<ThemeBloc>().add(ToggleThemeEvent());
                      },
                    );
                  },
                ),
                SwitchListTile(
                  secondary: const Icon(Icons.notifications_active),
                  title: const Text('Notifications'),
                  value: _notificationsEnabled,
                  onChanged: _toggleNotifications,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LanguageSwitcher extends StatelessWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageBloc, LanguageState>(
      builder: (context, state) {
        final currentLocale = state is LanguageLoaded ? state.locale : const Locale('fr');
        
        return DropdownButton<Locale>(
          value: currentLocale,
          onChanged: (Locale? newLocale) {
            if (newLocale != null) {
              context.read<LanguageBloc>().add(ChangeLanguageEvent(locale: newLocale));
            }
          },
          items: const [
            DropdownMenuItem<Locale>(
              value: Locale('fr'),
              child: Text('Français'),
            ),
            DropdownMenuItem<Locale>(
              value: Locale('en'),
              child: Text('English'),
            ),
          ],
        );
      },
    );
  }
}
