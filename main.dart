
import 'package:material_ui/material_ui.dart';

import 'call_page.dart';
import 'route_page.dart';
import 'share_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Layout Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  void openPage(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter layout demo'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Main destination image
            Image.asset(
              'images/lake.jpg',
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),

            // Title and rating
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Oeschinen Lake Campground',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Kandersteg, Switzerland',
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Icon(
                    Icons.star,
                    color: Colors.red,
                  ),

                  const Text('41'),
                ],
              ),
            ),

            // Navigation buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                buildButton(
                  icon: Icons.call,
                  label: 'CALL',
                  onPressed: () {
                    openPage(context, const CallPage());
                  },
                ),

                buildButton(
                  icon: Icons.near_me,
                  label: 'ROUTE',
                  onPressed: () {
                    openPage(context, const RoutePage());
                  },
                ),

                buildButton(
                  icon: Icons.share,
                  label: 'SHARE',
                  onPressed: () {
                    openPage(context, const SharePage());
                  },
                ),
              ],
            ),

            // Description
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'Lake Oeschinen lies at the foot of the '
                'Blüemlisalp in the Bernese Alps. Situated '
                '1,578 meters above sea level, it is one of '
                'the larger Alpine Lakes. A gondola ride from '
                'Kandersteg, followed by a half-hour walk '
                'through pastures and pine forest, leads you '
                'to the lake, which warms to 20 degrees '
                'Celsius in the summer. Activities enjoyed '
                'here include rowing and riding the summer '
                'toboggan run.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                ),
                textAlign: TextAlign.justify,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable navigation button
  Widget buildButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return TextButton(
      onPressed: onPressed,
      child: Column(
        children: [
          Icon(
            icon,
            color: Colors.deepPurple,
            size: 25,
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.deepPurple,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
