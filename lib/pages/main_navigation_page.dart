import 'package:flutter/material.dart';

import 'home_page.dart';
import 'stamp_page.dart';
import 'travel_plan_page.dart';
import 'my_page.dart';

class MainNavigationPage
    extends StatefulWidget {
  const MainNavigationPage({
    super.key,
  });

  @override
  State<MainNavigationPage>
      createState() =>
          _MainNavigationPageState();
}

class _MainNavigationPageState
    extends State<MainNavigationPage> {

  int currentIndex = 0;

  final pages = const [

    HomePage(),

    StampPage(),

    TravelPlanPage(),

    MyPage(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),

      bottomNavigationBar:
          NavigationBar(
        selectedIndex:
            currentIndex,

        onDestinationSelected:
            (index) {

          setState(() {

            currentIndex = index;
          });
        },

        destinations: const [

          NavigationDestination(
            icon:
                Icon(Icons.home_outlined),
            selectedIcon:
                Icon(Icons.home),
            label: 'ホーム',
          ),

          NavigationDestination(
            icon:
                Icon(Icons.collections_bookmark_outlined),
            selectedIcon:
                Icon(Icons.collections_bookmark),
            label: 'スタンプ帳',
          ),

          NavigationDestination(
            icon:
                Icon(Icons.map_outlined),
            selectedIcon:
                Icon(Icons.map),
            label: '旅行プラン',
          ),

          NavigationDestination(
            icon:
                Icon(Icons.person_outline),
            selectedIcon:
                Icon(Icons.person),
            label: 'マイページ',
          ),
        ],
      ),
    );
  }
}