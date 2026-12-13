import 'package:flutter/material.dart';

import 'pages/main_navigation_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: '旅コレ',

      theme: ThemeData(
        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),

        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,

          indicatorColor: Colors.green.shade100,

          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(fontWeight: FontWeight.bold);
            }

            return const TextStyle();
          }),
        ),
      ),

      home: const MainNavigationPage(),
    );
  }
}
