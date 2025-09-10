import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fat_app/presentation/blocs/language/language_bloc.dart';
import 'package:fat_app/presentation/blocs/language/language_event.dart';
import 'package:fat_app/l10n/app_localizations.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.settings),
      ),
      body: ListView(
        children: <Widget>[
          ListTile(
            title: Text(AppLocalizations.of(context)!.language),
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
    return DropdownButton<Locale>(
      value: Localizations.localeOf(context),
      onChanged: (Locale? newLocale) {
        if (newLocale != null) {
          context.read<LanguageBloc>().add(ChangeLanguageEvent(locale: newLocale));
        }
      },
      items: AppLocalizations.supportedLocales.map<DropdownMenuItem<Locale>>((Locale locale) {
        return DropdownMenuItem<Locale>(
          value: locale,
          child: Text(locale.languageCode == 'en' ? 'English' : 'Français'),
        );
      }).toList(),
    );
  }
}
