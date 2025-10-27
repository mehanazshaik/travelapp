import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../widgets/destination_card.dart';
import 'destination_detail_screen.dart';

class DestinationListScreen extends StatelessWidget {
  final String categoryId;
  const DestinationListScreen({super.key, required this.categoryId});

  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppState>(context);
    final destinations = app.getDestinationsForCategory(categoryId);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Destinations'),
        leading: BackButton(onPressed: () => Navigator.pop(context)),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            tooltip: 'Favorites',
            onPressed: () => Navigator.pushNamed(context, '/favorites'),
          ),
          IconButton(
            icon: const Icon(Icons.person),
            tooltip: 'Profile',
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: destinations.length,
        itemBuilder: (_, i) {
          final d = destinations[i];
          return GestureDetector(
            onTap: () {
              app.selectDestination(d);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DestinationDetailScreen(destination: d),
                ),
              );
            },
            child: DestinationCard(destination: d),
          );
        },
      ),
    );
  }
}
