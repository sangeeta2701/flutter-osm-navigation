import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:open_street_map_app/core/utils/app_constants.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialZoom: AppConstants.defaultZoom,
              initialCenter: LatLng(27.7171, 84.3240)
            ),
            children: [
            TileLayer(
              maxZoom: 19,
              urlTemplate: AppConstants.osmTileUrl,
              userAgentPackageName: 'com.example.open_street_map_app',
            ),
          ],),
        ],
      ),
    );
  }
}