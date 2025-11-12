import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_animate/flutter_animate.dart';

// Core
import 'package:uni_bridge/core/constants/app_colors.dart';
import 'package:uni_bridge/core/constants/app_text_styles.dart';

// Providers & Managers
import 'package:uni_bridge/core/providers/settings_provider.dart';
import 'package:uni_bridge/core/widgets/app_toast.dart'; // AppStateManager 포함
import 'package:uni_bridge/core/features/profile/user_provider.dart';
import 'package:uni_bridge/core/features/checklist/checklist_provider.dart';
import 'package:uni_bridge/core/features/community/community_provider.dart';
import 'package:uni_bridge/core/features/resources/resource_provider.dart';

// Screens
import 'package:uni_bridge/core/features/checklist/checklist_screen.dart';
import 'package:uni_bridge/core/features/community/community_screen.dart';
import 'package:uni_bridge/core/features/profile/profile_screen.dart';
import 'package:uni_bridge/core/features/resources/resource_screen.dart';
import 'package:uni_bridge/core/features/dashboard/dashboard_screen.dart'; // ✅ Новый экран Dashboard

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('settings');
  await Hive.openBox('data');

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));

  runApp(const UniBridgeApp());
}

class UniBridgeApp extends StatelessWidget {
  const UniBridgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => AppStateManager()),
        ChangeNotifierProvider(create: (_) => ChecklistProvider()),
        ChangeNotifierProvider(create: (_) => CommunityProvider()),
        ChangeNotifierProvider(create: (_) => ResourceProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, _) {
          return MaterialApp(
            title: 'UniBridge',
            debugShowCheckedModeBanner: false,
            supportedLocales: const [Locale('ko'), Locale('en')],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            locale: settings.locale,
            themeMode: settings.themeMode,
            theme: _buildLightTheme(),
            darkTheme: _buildDarkTheme(),
            home: const MainTabContainer(),
          );
        },
      ),
    );
  }

  // 🌞 Светлая тема
  ThemeData _buildLightTheme() {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: AppColors.brandPrimary,
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFF8FAFF),
      textTheme: TextTheme(
        bodyLarge: AppTextStyles.body,
        bodyMedium: AppTextStyles.body,
        headlineSmall: AppTextStyles.h2,
        titleLarge: AppTextStyles.h2,
        labelLarge: AppTextStyles.small,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.brandPrimary,
        titleTextStyle: AppTextStyles.h2.copyWith(color: Colors.white),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        shadowColor: Colors.black12,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  // 🌙 Тёмная тема
  ThemeData _buildDarkTheme() {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: AppColors.brandPrimary,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.backgroundDark,
      textTheme: TextTheme(
        bodyLarge: AppTextStyles.body.copyWith(color: Colors.white70),
        bodyMedium: AppTextStyles.body.copyWith(color: Colors.white70),
        headlineSmall: AppTextStyles.h2.copyWith(color: Colors.white),
        titleLarge: AppTextStyles.h2.copyWith(color: Colors.white),
        labelLarge: AppTextStyles.small.copyWith(color: Colors.white),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.brandPrimary.withOpacity(0.85),
        titleTextStyle: AppTextStyles.h2.copyWith(color: Colors.white),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF1E1E1E),
        shadowColor: Colors.black45,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}

class MainTabContainer extends StatefulWidget {
  const MainTabContainer({super.key});

  @override
  State<MainTabContainer> createState() => _MainTabContainerState();
}

class _MainTabContainerState extends State<MainTabContainer> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    DashboardScreen(),
    ChecklistScreen(),
    CommunityScreen(),
    ResourceScreen(),
    ProfileScreen(),
  ];

  void _onTabTapped(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final stateManager = context.watch<AppStateManager>();

    return Scaffold(
      body: Stack(
        children: [
          _screens[_currentIndex]
              .animate()
              .fadeIn(duration: 400.ms)
              .scale(begin: const Offset(0.98, 0.98), end: const Offset(1, 1)),

          // ✅ Toast сообщение поверх контента
          if (stateManager.toastMessage.isNotEmpty)
            Positioned(
              bottom: kBottomNavigationBarHeight + 10,
              left: 20,
              right: 20,
              child: GlassToastCard(message: stateManager.toastMessage),
            ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _onTabTapped,
        animationDuration: const Duration(milliseconds: 300),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: '대시보드'),
          NavigationDestination(icon: Icon(Icons.check_circle_outline), selectedIcon: Icon(Icons.check_circle), label: '체크리스트'),
          NavigationDestination(icon: Icon(Icons.group_outlined), selectedIcon: Icon(Icons.group), label: '커뮤니티'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: '자료실'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: '마이페이지'),
        ],
      ),
    );
  }
}
