import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fat_app/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import '../home/home_screen.dart';
import '../contact/contact_screen.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/app_constants.dart';
import '../settings/settings_screen.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../presentation/blocs/language/language_bloc.dart';
import '../../../presentation/blocs/language/language_state.dart';
import '../../../data/services/ticker_service.dart';
import '../../widgets/common/scrolling_ticker.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  final List<Widget> _screens = [
    const HomeScreen(),
    const ContactScreen(),
    const SettingsScreen(),
  ];

  List<BottomNavigationBarItem> _buildNavItems(BuildContext context) {
    return [
      BottomNavigationBarItem(
        icon: const Icon(Icons.home_outlined),
        activeIcon: const Icon(Icons.home),
        label: AppLocalizations.of(context)?.home ?? 'Accueil',
      ),
      BottomNavigationBarItem(
        icon: const Icon(Icons.contact_mail_outlined),
        activeIcon: const Icon(Icons.contact_mail),
        label: 'Contact',
      ),
      BottomNavigationBarItem(
        icon: const Icon(Icons.settings_outlined),
        activeIcon: const Icon(Icons.settings),
        label: AppLocalizations.of(context)?.settings ?? 'Paramètres',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    // Utiliser BlocBuilder pour reconstruire l'interface quand la langue change
    return BlocBuilder<LanguageBloc, LanguageState>(
      builder: (context, languageState) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) async {
            if (didPop) return;
            
            if (_currentIndex != 0) {
              _changeTab(0);
              return;
            }
            
            final shouldPop = await _showExitDialog(context);
            if (shouldPop && context.mounted) {
              SystemNavigator.pop();
            }
          },
          child: Scaffold(
            body: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              children: _screens,
            ),
            bottomNavigationBar: Consumer<TickerService>(
              builder: (context, tickerService, _) {
                final ticker = tickerService.config;
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (ticker.enabled && ticker.text.isNotEmpty)
                      ScrollingTicker(config: ticker),
                    BottomNavigationBar(
                      currentIndex: _currentIndex,
                      onTap: _changeTab,
                      type: BottomNavigationBarType.fixed,
                      backgroundColor: AppColors.cardBackground(context),
                      selectedItemColor: AppColors.primaryBlue,
                      unselectedItemColor: AppColors.textSecondary(context),
                      selectedLabelStyle: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                      unselectedLabelStyle: const TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                      ),
                      items: _buildNavItems(context),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }

  void _changeTab(int index) {
    if (index != _currentIndex) {
      setState(() {
        _currentIndex = index;
      });
      _pageController.animateToPage(
        index,
        duration: AppConstants.mediumAnimation,
        curve: Curves.easeInOut,
      );
    }
  }

  Widget _buildDrawer() {
    return Drawer(
      child: Column(
        children: [
          // Header avec gradient
          Container(
            height: 200,
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CircleAvatar(
                      radius: 40,
                      backgroundColor: AppColors.pureWhite,
                      child: Icon(
                        Icons.person,
                        size: 40,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Faustin Archange TOUADERA',
                      style: TextStyle(
                        color: AppColors.pureWhite,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'Président de la République Centrafricaine',
                      style: TextStyle(
                        color: AppColors.pureWhite,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Menu items
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerItem(
                  icon: Icons.person_outline,
                  title: AppLocalizations.of(context)!.biography,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/biography');
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.format_quote,
                  title: AppLocalizations.of(context)!.quotes,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/quotes');
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.library_books,
                  title: AppLocalizations.of(context)!.publications,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/publications');
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.bug_report,
                  title: 'Test API',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/api-test');
                  },
                ),
                const Divider(),
                _buildDrawerItem(
                  icon: Icons.contact_mail,
                  title: 'Contact',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/contact');
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.search,
                  title: AppLocalizations.of(context)!.search,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/search');
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.settings,
                  title: AppLocalizations.of(context)!.settings,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/settings');
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.info_outline,
                  title: AppLocalizations.of(context)!.about,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/about');
                  },
                ),
              ],
            ),
          ),

          // Footer
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  width: 60,
                  height: 30,
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Center(
                    child: Text(
                      'RCA',
                      style: TextStyle(
                        color: AppColors.pureWhite,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'République Centrafricaine',
                  style: TextStyle(
                    color: AppColors.textSecondary(context),
                    fontSize: 12,
                  ),
                ),
                Text(
                  'Version 1.0.0',
                  style: TextStyle(
                    color: AppColors.textLight(context),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: AppColors.primaryBlue,
      ),
      title: Text(title),
      onTap: onTap,
    );
  }

  Future<bool> _showExitDialog(BuildContext context) async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context)!.exitApp),
        content: Text(AppLocalizations.of(context)?.exitAppConfirm ?? 'Êtes-vous sûr de vouloir quitter l\'application ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Quitter'),
          ),
        ],
      ),
    ) ?? false;
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
