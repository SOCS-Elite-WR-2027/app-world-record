import 'package:material_ui/material_ui.dart';

import 'screens/calculator_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

enum _AppStage { splash, onboarding, home }

class TollMateApp extends StatefulWidget {
  const TollMateApp({
    super.key,
    this.showSplash = true,
    this.showOnboarding = true,
  });

  final bool showSplash;
  final bool showOnboarding;

  @override
  State<TollMateApp> createState() => _TollMateAppState();
}

class _TollMateAppState extends State<TollMateApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;
  late _AppStage _stage;

  @override
  void initState() {
    super.initState();
    if (widget.showSplash) {
      _stage = _AppStage.splash;
    } else if (widget.showOnboarding) {
      _stage = _AppStage.onboarding;
    } else {
      _stage = _AppStage.home;
    }
  }

  Widget _buildHome() {
    final destinations = <Widget>[
      DashboardScreen(onCalculate: () => setState(() => _selectedIndex = 1)),
      const CalculatorScreen(),
      const HistoryScreen(),
      const GuideScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: destinations),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.toll_outlined), selectedIcon: Icon(Icons.toll), label: 'Estimate'),
          NavigationDestination(icon: Icon(Icons.history_outlined), selectedIcon: Icon(Icons.history), label: 'History'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Guide'),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget screen = switch (_stage) {
      _AppStage.splash => SplashScreen(
          onFinished: () => setState(() {
            _stage = widget.showOnboarding ? _AppStage.onboarding : _AppStage.home;
          }),
        ),
      _AppStage.onboarding => OnboardingScreen(
          onComplete: () => setState(() => _stage = _AppStage.home),
        ),
      _AppStage.home => _buildHome(),
    };

    return MaterialApp(
      title: 'TollMate',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: screen,
    );
  }
}
