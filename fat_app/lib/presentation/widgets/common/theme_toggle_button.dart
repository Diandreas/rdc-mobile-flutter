import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/colors.dart';
import '../../blocs/theme/theme_bloc.dart';
import '../../blocs/theme/theme_event.dart';
import '../../blocs/theme/theme_state.dart';

class ThemeToggleButton extends StatelessWidget {
  final bool isInDrawer;
  
  const ThemeToggleButton({
    super.key,
    this.isInDrawer = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        if (state is! ThemeLoaded) {
          return const SizedBox.shrink();
        }

        if (isInDrawer) {
          return _buildDrawerThemeItem(context, state);
        } else {
          return _buildIconThemeButton(context, state);
        }
      },
    );
  }

  Widget _buildIconThemeButton(BuildContext context, ThemeLoaded state) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: IconButton(
        onPressed: () => _toggleTheme(context),
        icon: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Icon(
            state.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            key: ValueKey(state.isDarkMode),
            color: AppColors.primaryBlue,
          ),
        ),
        style: IconButton.styleFrom(
          backgroundColor: AppColors.primaryBlue.withValues(alpha: 0.1),
          foregroundColor: AppColors.primaryBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        tooltip: state.isDarkMode ? 'Mode clair' : 'Mode sombre',
      ),
    );
  }

  Widget _buildDrawerThemeItem(BuildContext context, ThemeLoaded state) {
    return ListTile(
      leading: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: Icon(
          state.isDarkMode ? Icons.light_mode : Icons.dark_mode,
          key: ValueKey(state.isDarkMode),
          color: AppColors.primaryBlue,
        ),
      ),
      title: Text(
        state.isDarkMode ? 'Mode clair' : 'Mode sombre',
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        _getThemeDescription(state),
        style: TextStyle(
          fontSize: 12,
          color: AppColors.textSecondary(context),
        ),
      ),
      onTap: () => _toggleTheme(context),
      trailing: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 50,
        height: 30,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: state.isDarkMode 
              ? AppColors.primaryBlue 
              : AppColors.primaryBlue.withValues(alpha: 0.3),
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              left: state.isDarkMode ? 22 : 2,
              top: 2,
              child: Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.pureWhite,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  state.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  size: 16,
                  color: state.isDarkMode 
                      ? AppColors.primaryBlue 
                      : Colors.amber,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getThemeDescription(ThemeLoaded state) {
    switch (state.themeMode) {
      case ThemeMode.light:
        return 'Thème clair activé';
      case ThemeMode.dark:
        return 'Thème sombre activé';
      case ThemeMode.system:
        return 'Suit le système';
    }
  }

  void _toggleTheme(BuildContext context) {
    context.read<ThemeBloc>().add(ToggleThemeEvent());
    
    // Feedback haptique
    HapticFeedback.selectionClick();
    
    // Animation de feedback visuel
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, state) {
            if (state is ThemeLoaded) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    state.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                    color: AppColors.pureWhite,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${state.isDarkMode ? 'Mode sombre' : 'Mode clair'} activé',
                    style: const TextStyle(
                      color: AppColors.pureWhite,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              );
            }
            return const Text('Thème modifié');
          },
        ),
        backgroundColor: AppColors.primaryBlue,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        margin: const EdgeInsets.all(16),
      ),
    );
  }
}