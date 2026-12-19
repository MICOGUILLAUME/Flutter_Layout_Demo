
import 'package:material_ui/material_ui.dart';

class RoutePage extends StatelessWidget {
  const RoutePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Route'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              'images/chelsea.jpeg',
              width: double.infinity,
              height: 280,
              fit: BoxFit.cover,
            ),

            const Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Destination Route',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 15),

                  ListTile(
                    leading: Icon(
                      Icons.location_on,
                      color: Colors.red,
                    ),
                    title: Text('Starting Point'),
                    subtitle: Text('Kandersteg, Switzerland'),
                  ),

                  ListTile(
                    leading: Icon(
                      Icons.flag,
                      color: Colors.green,
                    ),
                    title: Text('Destination'),
                    subtitle: Text('Oeschinen Lake'),
                  ),

                  ListTile(
                    leading: Icon(Icons.directions_walk),
                    title: Text('Travel Information'),
                    subtitle: Text(
                      'Enjoy a beautiful walk through '
                      'pastures and pine forest to reach '
                      'the lake.',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
