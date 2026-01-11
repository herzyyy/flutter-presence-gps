import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapCard extends StatelessWidget {
  final LatLng? currentPosition;
  final LatLng campusCoordinate;
  final double allowedRadius;

  const MapCard({
    super.key,
    required this.currentPosition,
    required this.campusCoordinate,
    required this.allowedRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 3,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          height: 300,
          child: currentPosition == null
              ? const Center(child: Text("Lokasi belum tersedia"))
              : FlutterMap(
                  options: MapOptions(
                    initialCenter: currentPosition!,
                    initialZoom: 16,
                  ),
                  children: [
                    TileLayer(urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png"),
                    CircleLayer(
                      circles: [
                        CircleMarker(
                          point: campusCoordinate,
                          radius: allowedRadius,
                          useRadiusInMeter: true,
                          color: Colors.green.withOpacity(0.2),
                          borderColor: Colors.green,
                        )
                      ],
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: currentPosition!,
                          width: 60,
                          height: 60,
                          child: const Icon(Icons.location_pin, size: 40, color: Colors.red),
                        ),
                        Marker(
                          point: campusCoordinate,
                          width: 60,
                          height: 60,
                          child: const Icon(Icons.school, size: 36, color: Colors.green),
                        ),
                      ],
                    )
                  ],
                ),
        ),
      ),
    );
  }
}

