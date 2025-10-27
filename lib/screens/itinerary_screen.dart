import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../widgets/bottom_nav.dart';

class ItineraryScreen extends StatelessWidget {
  const ItineraryScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppState>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Itinerary Planner')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: app.itinerary.isEmpty
            ? const Center(
                child: Text('No plans yet. Add destinations from details.'),
              )
            : ListView(
                children: app.itinerary.entries.map((e) {
                  return Card(
                    child: ListTile(
                      title: Text('${e.key.toLocal()}'.split(' ')[0]),
                      subtitle: Text(e.value.map((d) => d.name).join(', ')),
                    ),
                  );
                }).toList(),
              ),
      ),
      bottomNavigationBar: BottomNav(
        currentIndex: 3,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushNamed(context, '/home');
              break;
            case 1:
              Navigator.pushNamed(context, '/map');
              break;
            case 2:
              Navigator.pushNamed(context, '/favorites');
              break;
            case 3:
              // already here
              break;
            case 4:
              Navigator.pushNamed(context, '/profile');
              break;
          }
        },
      ),
    );
  }
}
