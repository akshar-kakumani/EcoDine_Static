import 'package:permission_handler/permission_handler.dart';
import 'package:geolocator/geolocator.dart';
import 'package:app_settings/app_settings.dart';

class LocationService {
  static Future<bool> checkLocationPermission() async {
    // First check if location services are enabled
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    // Then check permission status
    LocationPermission permission = await Geolocator.checkPermission();
    
    // If permission is denied, request it
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    // If permission is permanently denied, return false
    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    // If we get here, permission is granted
    return true;
  }

  static Future<bool> isLocationServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  static Future<void> openLocationSettings() async {
    AppSettings.openAppSettings(type: AppSettingsType.location);
  }

  static Future<Position?> getCurrentLocation() async {
    try {
      if (await checkLocationPermission()) {
        return await Geolocator.getCurrentPosition();
      }
      return null;
    } catch (e) {
      return null;
    }
  }
} 