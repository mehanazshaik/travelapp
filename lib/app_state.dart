import 'package:flutter/material.dart';
import 'dart:async';
import 'models/destination.dart';
import 'data/mock_data.dart';

class AppState extends ChangeNotifier {
  bool showSplash = true;
  bool isLoggedIn = false;
  bool darkMode = false;
  bool accountPrivate = false;
  bool searchEnabled = true;
  bool allowBackNavigation = true;

  // user profile
  String userName = 'Traveler';
  String userAvatar = 'assets/images/app_logo.png';

  // Current nav and selections
  String selectedCategoryId = '';
  Destination? selectedDestination;
  List<Destination> favorites = [];
  Map<DateTime, List<Destination>> itinerary = {};

  AppState() {
    // auto hide splash after 2s using a Timer so it can be cancelled in tests
    _splashTimer = Timer(const Duration(milliseconds: 2000), () {
      showSplash = false;
      notifyListeners();
    });
  }

  Timer? _splashTimer;

  void login() {
    isLoggedIn = true;
    notifyListeners();
  }

  void toggleDarkMode(bool v) {
    darkMode = v;
    notifyListeners();
  }

  void toggleAccountPrivate(bool v) {
    accountPrivate = v;
    notifyListeners();
  }

  void toggleSearchEnabled(bool v) {
    searchEnabled = v;
    notifyListeners();
  }

  void toggleAllowBackNavigation(bool v) {
    allowBackNavigation = v;
    notifyListeners();
  }

  void logout() {
    isLoggedIn = false;
    notifyListeners();
  }

  void updateProfile({String? name, String? avatar}) {
    if (name != null) userName = name;
    if (avatar != null) userAvatar = avatar;
    notifyListeners();
  }

  void selectCategory(String id) {
    selectedCategoryId = id;
    notifyListeners();
  }

  void selectDestination(Destination d) {
    selectedDestination = d;
    notifyListeners();
  }

  void toggleFavorite(Destination d) {
    if (favorites.contains(d))
      favorites.remove(d);
    else
      favorites.add(d);
    notifyListeners();
  }

  void addToItinerary(DateTime day, Destination d) {
    itinerary.putIfAbsent(day, () => []);
    itinerary[day]!.add(d);
    notifyListeners();
  }

  // helpers
  List<Destination> getDestinationsForCategory(String catId) {
    return mockDestinations.where((d) => d.categoryId == catId).toList();
  }

  @override
  void dispose() {
    _splashTimer?.cancel();
    super.dispose();
  }
}
