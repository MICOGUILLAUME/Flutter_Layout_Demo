import 'package:material_ui/material_ui.dart';
class CallPage extends StatelessWidget {
  const CallPage({super.key});

  static const List<Map<String, String>> contacts = [
    {'name': 'Aline Uwase', 'phone': '+250 788 100 001'},
    {'name': 'Eric Mugisha', 'phone': '+250 788 100 002'},
    {'name': 'Grace Ingabire', 'phone': '+250 788 100 003'},
    {'name': 'Jean Claude Niyonzima', 'phone': '+250 788 100 004'},
    {'name': 'Diane Mukamana', 'phone': '+250 788 100 005'},
    {'name': 'Patrick Habimana', 'phone': '+250 788 100 006'},
    {'name': 'Sandrine Umutoni', 'phone': '+250 788 100 007'},
    {'name': 'David Nshuti', 'phone': '+250 788 100 008'},
    {'name': 'Clarisse Iradukunda', 'phone': '+250 788 100 009'},
    {'name': 'Samuel Kayitare', 'phone': '+250 788 100 010'},
    {'name': 'Chantal Uwimana', 'phone': '+250 788 100 011'},
    {'name': 'Olivier Ndayisaba', 'phone': '+250 788 100 012'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Call')),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final c = contacts[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Text(c['name']![0])),
              title: Text(c['name']!),
              subtitle: Text(c['phone']!),
              trailing: const Icon(Icons.phone),
            ),
          );
        },
      ),
    );
  }
}