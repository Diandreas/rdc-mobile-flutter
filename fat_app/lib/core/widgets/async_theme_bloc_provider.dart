import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/services/theme_service.dart';
import '../../presentation/blocs/theme/theme_bloc.dart';
import '../../presentation/blocs/theme/theme_event.dart';

class AsyncThemeBlocProvider extends StatelessWidget {
  final Widget child;

  const AsyncThemeBlocProvider({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SharedPreferences>(
      future: SharedPreferences.getInstance(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return BlocProvider<ThemeBloc>(
            create: (context) => ThemeBloc(
              themeService: ThemeService(snapshot.data!),
            )..add(LoadThemeEvent()),
            child: child,
          );
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}
