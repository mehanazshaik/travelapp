import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../widgets/destination_card.dart';
import '../widgets/bottom_nav.dart';
import 'destination_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppState>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: app.favorites.isEmpty
          ? const Center(child: Text('No favorites yet'))
          : ListView.builder(
              itemCount: app.favorites.length,
              itemBuilder: (_, i) => Dismissible(
                key: ValueKey(app.favorites[i].id),
                onDismissed: (_) => app.toggleFavorite(app.favorites[i]),
                child: GestureDetector(
                  onTap: () {
                    app.selectDestination(app.favorites[i]);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DestinationDetailScreen(
                          destination: app.favorites[i],
                        ),
                      ),
                    );
                  },
                  child: DestinationCard(destination: app.favorites[i]),
                ),
              ),
            ),
      bottomNavigationBar: BottomNav(
        currentIndex: 2,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushNamed(context, '/home');
              break;
            case 1:
              Navigator.pushNamed(context, '/map');
              break;
            case 2:
              // already here
              break;
            case 3:
              Navigator.pushNamed(context, '/itinerary');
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
