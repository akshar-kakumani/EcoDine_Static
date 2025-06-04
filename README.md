# EcoDine - Sustainable Food App

EcoDine is a mobile application that helps users make sustainable food choices while considering their dietary preferences, health metrics, and location.

## Features

- **Profile Management**
  - Profile picture upload
  - Personal details (name, email)
  - Health metrics (weight, height, activity level)
  - Dietary preferences
  - Sustainability score tracking
  - Data is persisted locally (safe after app restart)

- **Meal Planning**
  - Personalized meal recommendations
  - Dietary preference-based filtering
  - Budget-friendly options
  - Sustainable food choices

- **Recommendations**
  - Filtered by dietary preferences
  - Budget-friendly options
  - Sustainable choices
  - Age-appropriate recommendations
  - **Location-based recommendations**: Only shows restaurants within a 3km radius of your current location
  - **Distance to each restaurant** is displayed

- **Map Integration**
  - Dedicated Map tab in the bottom navigation bar
  - Interactive map using OpenStreetMap (via flutter_map)
  - Shows your current location
  - Shows all nearby restaurants (within 3km) as map markers

- **Navigation**
  - Bottom navigation bar with Home, Menu, Orders, Map, and Profile tabs
  - Map tab is placed before Profile for quick access

- **Permissions & Location**
  - App requests location permission and guides users to enable location services
  - "Open Settings" button takes users directly to device location settings

## Login Credentials

Default user credentials:
- Email: user@example.com
- Password: Not required (local app)

## Getting Started

1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Run `flutter run` to start the app

## Dependencies

- Flutter SDK
- image_picker: ^1.1.2
- shared_preferences: ^2.2.2
- flutter_screenutil: ^5.9.0
- geolocator: ^11.1.0
- permission_handler: ^12.0.0+1
- app_settings: ^6.1.1
- flutter_map: ^8.1.1
- latlong2: ^0.9.1

## Project Structure

```
lib/
├── core/
│   └── utils/
│       └── constants.dart
├── features/
│   ├── profile/
│   │   ├── domain/
│   │   │   └── models/
│   │   │       └── user_model.dart
│   │   └── presentation/
│   │       └── screens/
│   │           └── profile_screen.dart
│   ├── meal_planner/
│   │   └── presentation/
│   │       └── screens/
│   │           └── meal_planner_screen.dart
│   ├── recommendations/
│   │   ├── data/
│   │   │   └── mock_recommendations.dart
│   │   ├── domain/
│   │   │   └── models/
│   │   │       └── recommendation_model.dart
│   │   └── presentation/
│   │       └── screens/
│   │           └── recommendations_screen.dart
│   └── map/
│       └── presentation/
│           └── screens/
│               └── map_screen.dart
└── main.dart
```

## Contributing

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Create a new Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.
