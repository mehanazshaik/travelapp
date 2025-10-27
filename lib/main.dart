import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

// Import files
import 'app_state.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart'; // ✅ Added SignUpScreen import
import 'screens/home_screen.dart';
import 'screens/map_view_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/itinerary_screen.dart';
import 'screens/search_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/profile_edit_screen.dart';

void main() {
  runApp(const TravelApp());
}

class TravelApp extends StatelessWidget {
  const TravelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppState(),
      child: Consumer<AppState>(
        builder: (context, appState, _) {
          return MaterialApp(
            title: 'Travel Destinations Gallery',
            debugShowCheckedModeBanner: false,

            // ✅ Light theme
            theme: ThemeData(
              textTheme: GoogleFonts.poppinsTextTheme(),
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
            ),

            // ✅ Dark theme
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              textTheme: GoogleFonts.poppinsTextTheme(
                ThemeData(brightness: Brightness.dark).textTheme,
              ),
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.blueAccent,
                brightness: Brightness.dark,
              ),
              scaffoldBackgroundColor: Colors.black,
            ),

            // ✅ Theme mode based on app state
            themeMode: appState.darkMode ? ThemeMode.dark : ThemeMode.light,

            // ✅ Navigation routes
            routes: {
              '/login': (_) => const LoginScreen(),
              '/signup': (_) => const SignUpScreen(), // ✅ Added signup route
              '/home': (_) => const HomeScreen(),
              '/map': (_) => const MapViewScreen(),
              '/favorites': (_) => const FavoritesScreen(),
              '/settings': (_) => const SettingsScreen(),
              '/profile/edit': (_) => const ProfileEditScreen(),
              '/itinerary': (_) => const ItineraryScreen(),
              '/search': (_) => const SearchScreen(),
              '/profile': (_) => const ProfileScreen(),
            },

            // ✅ Root logic (splash → login/home)
            home: const Root(),
          );
        },
      ),
    );
  }
}

class Root extends StatelessWidget {
  const Root({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    // ✅ Splash screen first
    if (appState.showSplash) {
      return const SplashScreen();
    }

    // ✅ Conditional login/home
    return appState.isLoggedIn ? const HomeScreen() : const LoginScreen();
  }
}
