import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../../recommendations/data/mock_recommendations.dart';
import '../../../recommendations/domain/models/recommendation_model.dart';
import '../../../../core/services/location_service.dart';
import 'package:geolocator/geolocator.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  Position? _userPosition;
  List<FoodRecommendation> _nearbyRestaurants = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _initMapData();
  }

  Future<void> _initMapData() async {
    setState(() { _loading = true; });
    _userPosition = await LocationService.getCurrentLocation();
    if (_userPosition != null) {
      _nearbyRestaurants = MockRecommendations.getRecommendations().where((rec) {
        final dist = Geolocator.distanceBetween(
          _userPosition!.latitude, _userPosition!.longitude, rec.latitude, rec.longitude);
        return dist <= 3000.0;
      }).toList();
    }
    setState(() { _loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nearby Restaurants Map')),
      body: _loading || _userPosition == null
          ? const Center(child: CircularProgressIndicator())
          : FlutterMap(
              options: MapOptions(
                initialCenter: LatLng(_userPosition!.latitude, _userPosition!.longitude),
                initialZoom: 15.0,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                  subdomains: const ['a', 'b', 'c'],
                ),
                MarkerLayer(
                  markers: [
                    // User marker
                    Marker(
                      width: 40,
                      height: 40,
                      point: LatLng(_userPosition!.latitude, _userPosition!.longitude),
                      child: const Icon(Icons.person_pin_circle, color: Colors.blue, size: 40),
                    ),
                    // Restaurant markers
                    ..._nearbyRestaurants.map((rec) => Marker(
                          width: 36,
                          height: 36,
                          point: LatLng(rec.latitude, rec.longitude),
                          child: Tooltip(
                            message: rec.name,
                            child: const Icon(Icons.restaurant, color: Colors.red, size: 32),
                          ),
                        )),
                  ],
                ),
              ],
            ),
    );
  }
} 