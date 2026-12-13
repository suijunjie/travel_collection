import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: const [

            _HeaderSection(),

            SizedBox(height: 20),

            _NextTravelCard(),

            SizedBox(height: 20),

            _NearbySpotCard(),

            SizedBox(height: 20),

            _RecentStampCard(),

            SizedBox(height: 20),

            _ProgressCard(),
          ],
        ),
      ),
    );
  }
}

//Header
class _HeaderSection
    extends StatelessWidget {

  const _HeaderSection();

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        Text(
          'こんにちは',
          style: Theme.of(context)
              .textTheme
              .bodyLarge,
        ),

        Text(
          '旅コレ',
          style: Theme.of(context)
              .textTheme
              .headlineMedium
              ?.copyWith(
                fontWeight:
                    FontWeight.bold,
              ),
        ),
      ],
    );
  }
}

//次の旅行予定カード
class _NextTravelCard
    extends StatelessWidget {

  const _NextTravelCard();

  @override
  Widget build(BuildContext context) {

    return Card(
      elevation: 1,

      child: Padding(
        padding:
            const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            const Row(
              children: [

                Icon(Icons.event),

                SizedBox(width: 8),

                Text(
                  '次の旅行予定',
                ),
              ],
            ),

            const SizedBox(height: 16),

            Text(
              '長野寺社巡り',
              style:
                  Theme.of(context)
                      .textTheme
                      .titleLarge,
            ),

            const SizedBox(height: 8),

            const Text('2027/05/03'),

            const Text('あと15日'),

            const Text(
              '訪問予定: 3スポット',
            ),
          ],
        ),
      ),
    );
  }
}

//近くの観光スポット
class _NearbySpotCard
    extends StatelessWidget {

  const _NearbySpotCard();

  @override
  Widget build(BuildContext context) {

    return Card(
      child: Padding(
        padding:
            const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            const Row(
              children: [

                Icon(
                  Icons.place,
                ),

                SizedBox(width: 8),

                Text(
                  '近くの観光スポット',
                ),
              ],
            ),

            const SizedBox(height: 16),

            const ListTile(
              leading:
                  Text('⛩️'),
              title:
                  Text('善光寺'),
              subtitle:
                  Text('250m'),
            ),

            const Divider(),

            const ListTile(
              leading:
                  Text('🏯'),
              title:
                  Text('松本城'),
              subtitle:
                  Text('1.2km'),
            ),
          ],
        ),
      ),
    );
  }
}

//最近取得したスタンプ
class _RecentStampCard
    extends StatelessWidget {

  const _RecentStampCard();

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        const Text(
          '🏆 最近取得したスタンプ',
        ),

        const SizedBox(height: 12),

        SizedBox(
          height: 140,

          child: ListView(
            scrollDirection:
                Axis.horizontal,

            children: [

              _stamp('善光寺'),
              _stamp('松本城'),
              _stamp('戸隠神社'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _stamp(String name) {

    return Container(
      width: 120,
      margin:
          const EdgeInsets.only(
        right: 12,
      ),

      child: Card(
        child: Column(
          children: [

            Expanded(
              child: Container(
                color:
                    Colors.green.shade50,
                child: const Center(
                  child: Icon(
                    Icons.photo,
                    size: 40,
                  ),
                ),
              ),
            ),

            Padding(
              padding:
                  const EdgeInsets.all(8),
              child: Text(name),
            ),
          ],
        ),
      ),
    );
  }
}

//コレクション進捗
class _ProgressCard
    extends StatelessWidget {

  const _ProgressCard();

  @override
  Widget build(BuildContext context) {

    const total = 120;
    const completed = 38;

    return Card(
      child: Padding(
        padding:
            const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            const Text(
              '📊 コレクション進捗',
            ),

            const SizedBox(height: 16),

            Text(
              '$completed / $total',
              style:
                  Theme.of(context)
                      .textTheme
                      .headlineMedium,
            ),

            const SizedBox(height: 16),

            LinearProgressIndicator(
              value:
                  completed / total,
            ),
          ],
        ),
      ),
    );
  }
}