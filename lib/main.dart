import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ページ
import 'pages/main_navigation_page.dart';

// Dummy Repository
import 'repositories/dummy/dummy_spot_repository.dart';
import 'repositories/dummy/dummy_travel_plan_repository.dart';

// SQLite Repository
import 'repositories/sqlite/sqlite_stamp_repository.dart';

// ViewModel
import 'viewmodels/home_view_model.dart';
import 'viewmodels/stamp_view_model.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(
      providers: [
        // スタンプRepository
        Provider<SqliteStampRepository>(create: (_) => SqliteStampRepository()),

        // ホーム画面
        ChangeNotifierProvider<HomeViewModel>(
          create: (context) => HomeViewModel(
            travelPlanRepository: DummyTravelPlanRepository(),

            spotRepository: DummySpotRepository(),

            stampRepository: context.read<SqliteStampRepository>(),
          )..load(),
        ),

        // スタンプ帳
        ChangeNotifierProvider<StampViewModel>(
          create: (context) =>
              StampViewModel(repository: context.read<SqliteStampRepository>())
                ..load(),
        ),
      ],

      child: const TabiColleApp(),
    ),
  );
}

class TabiColleApp extends StatelessWidget {
  const TabiColleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '旅コレ',

      debugShowCheckedModeBanner: false,

      // Material3テーマ
      theme: ThemeData(
        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),

        scaffoldBackgroundColor: const Color(0xFFF8F9FA),

        appBarTheme: const AppBarTheme(centerTitle: false, elevation: 0),

        cardTheme: const CardThemeData(elevation: 1, margin: EdgeInsets.zero),

        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,

          indicatorColor: const Color(0xFFDFF3E3),

          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(fontWeight: FontWeight.bold);
            }

            return const TextStyle(fontWeight: FontWeight.w500);
          }),

          iconTheme: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return IconThemeData(color: Colors.green.shade700, size: 28);
            }

            return const IconThemeData(color: Colors.grey, size: 24);
          }),
        ),
      ),

      home: const MainNavigationPage(),
    );
  }
}
