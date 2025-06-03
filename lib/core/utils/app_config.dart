import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:logger/logger.dart';
import 'package:geolocator/geolocator.dart';

import 'constants.dart';

/// AppConfig manages application configuration and initialization
class AppConfig {
  static final AppConfig _instance = AppConfig._internal();
  factory AppConfig() => _instance;
  AppConfig._internal();
  
  // Logger instance for application-wide logging
  static final Logger logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 8,
      lineLength: 120,
      colors: true,
      printEmojis: true,
      printTime: true,
    ),
  );
  
  // SharedPreferences instance for application-wide storage
  static late SharedPreferences _prefs;
  
  // App environment (development, staging, production)
  static String _environment = 'development';
  static String get environment => _environment;
  
  // User authentication state
  static bool _isAuthenticated = false;
  static bool get isAuthenticated => _isAuthenticated;
  
  // User location state
  static Position? _lastKnownPosition;
  static Position? get lastKnownPosition => _lastKnownPosition;
  
  // Feature flags
  static final Map<String, bool> _featureFlags = {
    'ai_recommendations': AppConstants.enableAiRecommendations,
    'live_inventory': AppConstants.enableLiveInventory,
    'parking_features': AppConstants.enableParkingFeatures,
    'vendor_features': AppConstants.enableVendorFeatures,
    'sustainability_metrics': AppConstants.enableSustainabilityMetrics,
  };
  
  /// Initialize the app configuration
  static Future<void> initialize() async {
    try {
      // Initialize shared preferences
      _prefs = await SharedPreferences.getInstance();
      
      // Check authentication status
      final token = _prefs.getString(AppConstants.tokenKey);
      _isAuthenticated = token != null && token.isNotEmpty;
      
      // Load last known position
      final lat = _prefs.getDouble('${AppConstants.locationKey}_lat');
      final lng = _prefs.getDouble('${AppConstants.locationKey}_lng');
      if (lat != null && lng != null) {
        _lastKnownPosition = Position(
          latitude: lat,
          longitude: lng,
          timestamp: DateTime.now(),
          accuracy: 0,
          altitude: 0,
          heading: 0,
          speed: 0,
          speedAccuracy: 0,
          altitudeAccuracy: 0,
          headingAccuracy: 0,
        );
      }
      
      // Initialize location services
      await initializeLocationServices();
      
      logger.i('AppConfig initialized successfully');
    } catch (e) {
      logger.e('Error initializing AppConfig: $e');
    }
  }
  
  /// Initialize location services
  static Future<String> initializeLocationServices() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        logger.w('Location services are disabled');
        return 'disabled';
      }
      
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          logger.w('Location permissions are denied');
          return 'denied';
        }
      }
      
      if (permission == LocationPermission.deniedForever) {
        logger.w('Location permissions are permanently denied');
        return 'deniedForever';
      }
      
      // Get current position
      final position = await Geolocator.getCurrentPosition();
      _lastKnownPosition = position;
      
      // Save to shared preferences
      await _prefs.setDouble('${AppConstants.locationKey}_lat', position.latitude);
      await _prefs.setDouble('${AppConstants.locationKey}_lng', position.longitude);
      
      logger.i('Location services initialized successfully');
      return 'ok';
    } catch (e) {
      logger.e('Error initializing location services: $e');
      return 'error';
    }
  }
  
  /// Set the app environment
  static void setEnvironment(String env) {
    _environment = env;
    logger.i('Environment set to: $env');
  }
  
  /// Set authentication state
  static Future<void> setAuthenticated(bool value, {String? token}) async {
    _isAuthenticated = value;
    if (value && token != null) {
      await _prefs.setString(AppConstants.tokenKey, token);
    } else if (!value) {
      await _prefs.remove(AppConstants.tokenKey);
    }
  }
  
  /// Get a feature flag value
  static bool getFeatureFlag(String key) {
    return _featureFlags[key] ?? false;
  }
  
  /// Set a feature flag value
  static void setFeatureFlag(String key, bool value) {
    _featureFlags[key] = value;
  }
  
  /// Save user data
  static Future<void> saveUserData(Map<String, dynamic> userData) async {
    await _prefs.setString(AppConstants.userKey, userData.toString());
  }
  
  /// Get user data
  static Map<String, dynamic>? getUserData() {
    final userData = _prefs.getString(AppConstants.userKey);
    if (userData != null && userData.isNotEmpty) {
      // In a real app, use json.decode here
      return {'data': userData};
    }
    return null;
  }
  
  /// Clear all app data (for logout)
  static Future<void> clearAppData() async {
    await _prefs.remove(AppConstants.tokenKey);
    await _prefs.remove(AppConstants.userKey);
    _isAuthenticated = false;
  }
}

