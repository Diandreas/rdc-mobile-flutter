import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fat_app/l10n/app_localizations.dart';
import 'package:fat_app/presentation/blocs/language/language_bloc.dart';
import 'package:fat_app/presentation/blocs/language/language_event.dart';
import 'package:fat_app/presentation/blocs/language/language_state.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)?.settings ?? 'Paramètres'),
      ),
      body: ListView(
        children: <Widget>[
          ListTile(
            title: Text(AppLocalizations.of(context)?.language ?? 'Langue'),
            trailing: LanguageSwitcher(),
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
