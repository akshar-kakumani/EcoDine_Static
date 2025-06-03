# EcoDine - Sustainable Food App

EcoDine is a mobile application that helps users make sustainable food choices while considering their dietary preferences and health metrics.

## Features

- Profile Management
  - Profile picture upload
  - Personal details (name, email)
  - Health metrics (weight, height, activity level)
  - Dietary preferences
  - Sustainability score tracking

- Meal Planning
  - Personalized meal recommendations
  - Dietary preference-based filtering
  - Budget-friendly options
  - Sustainable food choices

- Recommendations
  - Filtered by dietary preferences
  - Budget-friendly options
  - Sustainable choices
  - Age-appropriate recommendations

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
│   └── recommendations/
│       └── presentation/
│           └── screens/
│               └── recommendations_screen.dart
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
