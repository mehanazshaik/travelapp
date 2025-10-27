import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../data/mock_data.dart';
import 'destination_detail_screen.dart';

class MapViewScreen extends StatelessWidget {
  const MapViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final center = mockDestinations.isNotEmpty
        ? LatLng(mockDestinations[0].lat, mockDestinations[0].lng)
        : LatLng(20, 0);
    return Scaffold(
      appBar: AppBar(title: const Text('Map View')),
      body: FlutterMap(
        options: MapOptions(initialCenter: center, initialZoom: 2.5),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.travelappp',
          ),
          MarkerLayer(
            markers: mockDestinations.map((d) {
              return Marker(
                point: LatLng(d.lat, d.lng),
                width: 40,
                height: 40,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DestinationDetailScreen(destination: d),
                      ),
                    );
                  },
                  child: const Icon(
                    Icons.location_on,
                    size: 36,
                    color: Colors.redAccent,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
