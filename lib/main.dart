import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_screen.dart';
import 'features/production/production_screen.dart';
import 'features/history/history_screen.dart';
import 'features/settings/settings_screen.dart';
import 'services/shared_preferences_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final sharedPreferences = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(
          SharedPreferencesService(sharedPreferences),
        ),
      ],
      child: const OfficeRoomAIApp(),
    ),
  );
}

class OfficeRoomAIApp extends ConsumerWidget {
  const OfficeRoomAIApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CupertinoApp(
      title: 'Office Room AI',
      theme: AppTheme.lightTheme,
      home: MainNavigation(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const ProductionScreen(),
    const HistoryScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 600) {
          // Large screen layout (iPad, web) - Side Navigation Drawer
          return Row(
            children: [
              Container(
                width: 250,
                color: AppTheme.cream,
                child: Column(
                  children: [
                    const SizedBox(height: 60),
                    Text(
                      'Office AI',
                      style:
                          AppTheme.lightTheme.textTheme.navLargeTitleTextStyle,
                    ),
                    const SizedBox(height: 40),
                    _buildDrawerItem(0, CupertinoIcons.home, 'Home'),
                    _buildDrawerItem(1, CupertinoIcons.wand_stars, 'Studio'),
                    _buildDrawerItem(2, CupertinoIcons.clock, 'History'),
                    _buildDrawerItem(3, CupertinoIcons.settings, 'Settings'),
                  ],
                ),
              ),
              Expanded(child: _screens[_currentIndex]),
            ],
          );
        } else {
          // Narrow screen layout - Default Bottom Navigation (or optionally Top/Drawer if explicitly coded, but sticking to Cupertino standards)
          return CupertinoTabScaffold(
            tabBar: CupertinoTabBar(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              backgroundColor: AppTheme.glassWhite.withValues(alpha: 0.8),
              activeColor: AppTheme.sageGreen,
              inactiveColor: AppTheme.mochaBrown.withValues(alpha: 0.5),
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.home),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.wand_stars),
                  label: 'Studio',
                ),
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.clock),
                  label: 'History',
                ),
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.settings),
                  label: 'Settings',
                ),
              ],
            ),
            tabBuilder: (context, index) {
              return CupertinoTabView(
                builder: (context) {
                  return _screens[index];
                },
              );
            },
          );
        }
      },
    );
  }

  Widget _buildDrawerItem(int index, IconData icon, String label) {
    final isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        color: isSelected ? AppTheme.softBeige : null,
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? AppTheme.sageGreen
                  : AppTheme.mochaBrown.withValues(alpha: 0.5),
            ),
            const SizedBox(width: 16),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? AppTheme.espresso : AppTheme.mochaBrown,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
