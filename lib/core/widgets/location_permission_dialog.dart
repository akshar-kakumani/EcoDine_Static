import 'package:flutter/material.dart';
import 'package:ecodine/core/services/location_service.dart';

class LocationPermissionDialog extends StatelessWidget {
  final bool isLocationServiceDisabled;
  
  const LocationPermissionDialog({
    Key? key,
    this.isLocationServiceDisabled = false,
  }) : super(key: key);

  static Future<void> show(BuildContext context, {bool isLocationServiceDisabled = false}) async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return LocationPermissionDialog(isLocationServiceDisabled: isLocationServiceDisabled);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(isLocationServiceDisabled 
        ? 'Location Services Disabled' 
        : 'Location Permission Required'),
      content: Text(
        isLocationServiceDisabled
          ? 'Please enable location services in your device settings to use all features of EcoDine.'
          : 'This app needs access to location to provide you with nearby sustainable food options and local recommendations. Please enable location services.',
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text('Not Now'),
        ),
        TextButton(
          onPressed: () async {
            Navigator.of(context).pop();
            await LocationService.openLocationSettings();
          },
          child: const Text('Open Settings'),
        ),
      ],
    );
  }
} 