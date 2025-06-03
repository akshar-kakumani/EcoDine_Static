import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
// import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'config/routes.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/app_config.dart';
import 'core/utils/constants.dart';
import 'package:ecodine/features/profile/presentation/screens/profile_screen.dart';
import 'package:ecodine/features/meal_planner/presentation/screens/meal_planner_screen.dart';
import 'package:ecodine/features/recommendations/presentation/screens/recommendations_screen.dart';
import 'package:ecodine/core/services/location_service.dart';
import 'package:ecodine/core/widgets/location_permission_dialog.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive for local storage
  await Hive.initFlutter();
  
  // Initialize app configuration
  await AppConfig.initialize();
  
  await ProfileScreen.loadPreferences();
  
  runApp(const EcoDineApp());
}

class EcoDineApp extends StatelessWidget {
  const EcoDineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844), // Design size based on iPhone 14 Pro
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.system,
          routerConfig: AppRouter.router,
        );
      },
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Delay the check slightly to ensure the widget is mounted
    Future.delayed(Duration.zero, () {
      _checkLocationPermission();
    });
  }

  Future<void> _checkLocationPermission() async {
    // First check if location services are enabled
    final isEnabled = await LocationService.isLocationServiceEnabled();
    if (!isEnabled) {
      if (mounted) {
        await LocationPermissionDialog.show(context);
      }
      return;
    }

    // Then check permission status
    final hasPermission = await LocationService.checkLocationPermission();
    if (!hasPermission && mounted) {
      await LocationPermissionDialog.show(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EcoDine'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                context.push('/profile');
              },
              child: const Text('Profile'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                context.push('/meal-planner');
              },
              child: const Text('Meal Planner'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                context.push('/recommendations');
              },
              child: const Text('Recommendations'),
            ),
          ],
        ),
      ),
    );
  }
}
