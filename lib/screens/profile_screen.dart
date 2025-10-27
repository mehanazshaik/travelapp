import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../widgets/bottom_nav.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppState>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundImage: app.userAvatar.startsWith('http')
                  ? NetworkImage(app.userAvatar) as ImageProvider
                  : AssetImage(app.userAvatar),
            ),
            const SizedBox(height: 12),
            Text(
              app.userName,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/profile/edit'),
              icon: const Icon(Icons.edit),
              label: const Text('Edit Profile'),
            ),
            const SizedBox(height: 8),
            Text('Trips saved: ${app.favorites.length}'),
            const SizedBox(height: 16),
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
              title: const Text('Allow Back Navigation'),
              value: app.allowBackNavigation,
              onChanged: (v) => app.toggleAllowBackNavigation(v),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () => Navigator.pushNamed(context, '/settings'),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                app.logout();
                Navigator.pushReplacementNamed(context, '/login');
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNav(
        currentIndex: 4,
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
              Navigator.pushNamed(context, '/itinerary');
              break;
            case 4:
              // already here
              break;
          }
        },
      ),
    );
  }
}
