import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/mock_data.dart';
import '../widgets/destination_card.dart';
import '../app_state.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = '';
  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppState>(context);
    if (!app.searchEnabled) {
      return Scaffold(
        appBar: AppBar(title: const Text('Search')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Search is disabled.'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => app.toggleSearchEnabled(true),
                child: const Text('Enable Search'),
              ),
            ],
          ),
        ),
      );
    }
    final results = mockDestinations
        .where((d) => d.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search destinations',
              ),
              onChanged: (v) => setState(() => query = v),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),
              children:
                  results.map((d) => DestinationCard(destination: d)).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
