import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Consumer<AppState>(builder: (ctx, app, _) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('App Settings',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              SwitchListTile(
                title: const Text('Dark Mode'),
                value: app.darkMode,
                onChanged: (v) => app.toggleDarkMode(v),
              ),
              SwitchListTile(
                title: const Text('Private Account'),
                value: app.accountPrivate,
                onChanged: (v) => app.toggleAccountPrivate(v),
              ),
              SwitchListTile(
                title: const Text('Enable Search'),
                value: app.searchEnabled,
                onChanged: (v) => app.toggleSearchEnabled(v),
              ),
              const SizedBox(height: 12),
              const Text('Other settings can be added here.'),
            ],
          );
        }),
      ),
    );
  }
}
