import 'package:flutter/material.dart';

import 'pages/main_navigation_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const TabiColleApp());
}

class TabiColleApp extends StatelessWidget {
  const TabiColleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '旅コレ',

      debugShowCheckedModeBanner: false,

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
        ),
      ),

      home: const MainNavigationPage(),
    );
  }
}
