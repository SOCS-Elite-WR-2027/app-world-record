import 'package:material_ui/material_ui.dart';

import 'screens/analytics_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/login_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/transactions_screen.dart';
import 'screens/trips_screen.dart';
import 'theme/app_theme.dart';

enum _AppStage { splash, onboarding, auth, home }

class TollMateApp extends StatefulWidget {
  const TollMateApp({
    super.key,
    this.showSplash = true,
    this.showOnboarding = true,
    this.showAuth = true,
  });

  final bool showSplash;
  final bool showOnboarding;
  final bool showAuth;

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
    } else if (widget.showAuth) {
      _stage = _AppStage.auth;
    } else {
      _stage = _AppStage.home;
    }
  }

  Widget _buildHome() {
    final destinations = <Widget>[
      DashboardScreen(onCalculate: () => setState(() => _selectedIndex = 1)),
      const TripsScreen(),
      const TransactionsScreen(),
      const AnalyticsScreen(),
      ProfileScreen(
        onLogout: () => setState(() {
          _selectedIndex = 0;
          _stage = _AppStage.auth;
        }),
      ),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: destinations),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.route_outlined),
            selectedIcon: Icon(Icons.route_rounded),
            label: 'Trips',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long_rounded),
            label: 'Transactions',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart_rounded),
            label: 'Analytics',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget screen = switch (_stage) {
      _AppStage.splash => SplashScreen(
          onFinished: () => setState(() {
            if (widget.showOnboarding) {
              _stage = _AppStage.onboarding;
            } else if (widget.showAuth) {
              _stage = _AppStage.auth;
            } else {
              _stage = _AppStage.home;
            }
          }),
        ),
      _AppStage.onboarding => OnboardingScreen(
          onComplete: () => setState(() {
            _stage = widget.showAuth ? _AppStage.auth : _AppStage.home;
          }),
        ),
      _AppStage.auth => LoginScreen(
          onAuthenticated: () => setState(() => _stage = _AppStage.home),
        ),
      _AppStage.home => _buildHome(),
    };

    return MaterialApp(
      title: 'TollMate',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: KeyedSubtree(
          key: ValueKey(_stage),
          child: screen,
        ),
      ),
    );
  }
}
