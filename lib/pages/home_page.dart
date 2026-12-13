import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final isDesktop = width >= 900;

    return Scaffold(
      appBar: AppBar(title: const Text('旅コレ')),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),

          child: Padding(
            padding: const EdgeInsets.all(16),

            child: isDesktop ? const _DesktopLayout() : const _MobileLayout(),
          ),
        ),
      ),
    );
  }
}

class _MobileLayout extends StatelessWidget {
  const _MobileLayout();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        GreetingCard(),

        SizedBox(height: 16),

        NextTravelCard(),

        SizedBox(height: 16),

        NearbySpotCard(),

        SizedBox(height: 16),

        RecentStampCard(),

        SizedBox(height: 16),

        CollectionProgressCard(),
      ],
    );
  }
}

class _DesktopLayout extends StatelessWidget {
  const _DesktopLayout();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Expanded(
          child: Column(
            children: const [
              GreetingCard(),

              SizedBox(height: 16),

              NextTravelCard(),

              SizedBox(height: 16),

              NearbySpotCard(),
            ],
          ),
        ),

        const SizedBox(width: 16),

        Expanded(
          child: Column(
            children: const [
              RecentStampCard(),

              SizedBox(height: 16),

              CollectionProgressCard(),
            ],
          ),
        ),
      ],
    );
  }
}

class GreetingCard extends StatelessWidget {
  const GreetingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: const [
            Text('おかえりなさい'),

            SizedBox(height: 8),

            Text(
              '旅コレ',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class NextTravelCard extends StatelessWidget {
  const NextTravelCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.event)),

        title: const Text('長野寺社巡り'),

        subtitle: const Text('2027/05/03\nあと15日'),

        trailing: FilledButton(onPressed: () {}, child: const Text('詳細')),
      ),
    );
  }
}

class NearbySpotCard extends StatelessWidget {
  const NearbySpotCard({super.key});

  @override
  Widget build(BuildContext context) {
    final spots = [
      ('⛩️', '善光寺', '250m'),

      ('🏯', '松本城', '1.2km'),

      ('⛩️', '戸隠神社', '3.5km'),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text('近くの観光地'),

            const SizedBox(height: 12),

            ...spots.map((spot) {
              return ListTile(
                leading: Text(spot.$1),

                title: Text(spot.$2),

                trailing: Text(spot.$3),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class RecentStampCard extends StatelessWidget {
  const RecentStampCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text('最近取得したスタンプ'),

            const SizedBox(height: 16),

            SizedBox(
              height: 130,

              child: ListView(
                scrollDirection: Axis.horizontal,

                children: [_stamp('善光寺'), _stamp('松本城'), _stamp('戸隠神社')],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stamp(String title) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 12),

      child: Card(
        color: Colors.green.shade50,

        child: Center(child: Text(title)),
      ),
    );
  }
}

class CollectionProgressCard extends StatelessWidget {
  const CollectionProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    const total = 120;
    const completed = 38;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text('コレクション進捗'),

            const SizedBox(height: 16),

            const Text(
              '$completed / $total',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            LinearProgressIndicator(value: completed / total),
          ],
        ),
      ),
    );
  }
}
