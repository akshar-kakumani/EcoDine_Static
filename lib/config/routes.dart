import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/utils/app_config.dart';
import '../core/utils/constants.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/splash_screen.dart';
import '../features/home/presentation/screens/home_screen.dart';
import '../features/profile/presentation/screens/profile_screen.dart';
import '../features/recommendations/presentation/screens/recommendations_screen.dart';
import '../features/meal_planner/presentation/screens/meal_planner_screen.dart';
import '../features/orders/presentation/screens/payment_screen.dart';
import '../features/orders/presentation/screens/success_screen.dart';
import 'package:ecodine/features/recommendations/domain/models/recommendation_model.dart';

/// App routing configuration using GoRouter
class AppRouter {
  // Private constructor to prevent instantiation
  AppRouter._();
  
  /// The router instance
  static final GoRouter router = GoRouter(
    initialLocation: AppConstants.splashRoute,
    debugLogDiagnostics: true,
    redirect: _handleRedirect,
    refreshListenable: _RouterRefreshNotifier(),
    routes: [
      // Splash and Onboarding Routes
      GoRoute(
        path: AppConstants.splashRoute,
        builder: (context, state) => const SplashScreen(),
      ),
      
      // Auth Routes
      GoRoute(
        path: AppConstants.loginRoute,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppConstants.registerRoute,
        builder: (context, state) => const LoginScreen(isRegister: true),
      ),
      GoRoute(
        path: AppConstants.forgotPasswordRoute,
        builder: (context, state) => const LoginScreen(isForgotPassword: true),
      ),
      
      // Main App Routes
      GoRoute(
        path: AppConstants.homeRoute,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppConstants.recommendationsRoute,
        builder: (context, state) => const RecommendationsScreen(),
      ),
      GoRoute(
        path: AppConstants.restaurantDetailRoute,
        builder: (context, state) {
          final restaurantId = state.pathParameters['id'];
          return Scaffold(
            body: Center(child: Text('Restaurant Detail: $restaurantId')),
          );
        },
      ),
      GoRoute(
        path: AppConstants.menuRoute,
        builder: (context, state) {
          final menuId = state.pathParameters['id'];
          return Scaffold(
            body: Center(child: Text('Menu Detail: $menuId')),
          );
        },
      ),
      GoRoute(
        path: AppConstants.cartRoute,
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Cart Screen')),
        ),
      ),
      GoRoute(
        path: AppConstants.checkoutRoute,
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Checkout Screen')),
        ),
      ),
      GoRoute(
        path: AppConstants.ordersRoute,
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Orders Screen')),
        ),
      ),
      GoRoute(
        path: AppConstants.orderDetailRoute,
        builder: (context, state) {
          final orderId = state.pathParameters['id'];
          return Scaffold(
            body: Center(child: Text('Order Detail: $orderId')),
          );
        },
      ),
      GoRoute(
        path: AppConstants.profileRoute,
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: AppConstants.settingsRoute,
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Settings Screen')),
        ),
      ),
      GoRoute(
        path: AppConstants.notificationsRoute,
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Notifications Screen')),
        ),
      ),
      GoRoute(
        path: AppConstants.sustainabilityRoute,
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Sustainability Screen')),
        ),
      ),
      GoRoute(
        path: AppConstants.parkingRoute,
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Parking Screen')),
        ),
      ),
      
      // Vendor Routes
      GoRoute(
        path: AppConstants.vendorRoute,
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Vendor Login Screen')),
        ),
      ),
      GoRoute(
        path: AppConstants.vendorDashboardRoute,
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Vendor Dashboard Screen')),
        ),
      ),
      GoRoute(
        path: AppConstants.vendorMenuRoute,
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Vendor Menu Screen')),
        ),
      ),
      GoRoute(
        path: AppConstants.vendorOrdersRoute,
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Vendor Orders Screen')),
        ),
      ),
      GoRoute(
        path: AppConstants.vendorOffersRoute,
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Vendor Offers Screen')),
        ),
      ),
      GoRoute(
        path: AppConstants.mealPlannerRoute,
        builder: (context, state) => const MealPlannerScreen(),
      ),
      GoRoute(
        path: '/payment',
        builder: (context, state) {
          final selectedMeals = state.extra as List<dynamic>? ?? [];
          return PaymentScreen(selectedMeals: List<FoodRecommendation>.from(selectedMeals));
        },
      ),
      GoRoute(
        path: '/order-success',
        builder: (context, state) => const SuccessScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Page Not Found',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go(AppConstants.homeRoute),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
  
  /// Handle navigation redirects based on authentication state
  static String? _handleRedirect(BuildContext context, GoRouterState state) {
    final isAuthenticated = AppConfig.isAuthenticated;
    final isGoingToAuth = state.matchedLocation == AppConstants.loginRoute ||
                           state.matchedLocation == AppConstants.registerRoute ||
                           state.matchedLocation == AppConstants.forgotPasswordRoute;
    final isGoingToSplash = state.matchedLocation == AppConstants.splashRoute;
    
    // Allow splash screen access regardless of auth state
    if (isGoingToSplash) {
      return null;
    }
    
    // If not authenticated and not going to auth screen, redirect to login
    if (!isAuthenticated && !isGoingToAuth) {
      return AppConstants.loginRoute;
    }
    
    // If authenticated and going to auth screen, redirect to home
    if (isAuthenticated && isGoingToAuth) {
      return AppConstants.homeRoute;
    }
    
    // Handle vendor routes with special access check
    if (state.matchedLocation.startsWith('/vendor') && 
        !AppConfig.getFeatureFlag('vendor_features')) {
      return AppConstants.homeRoute;
    }
    
    // No redirect needed
    return null;
  }
}

/// Notifier to refresh the router when auth state changes
class _RouterRefreshNotifier extends ChangeNotifier {
  _RouterRefreshNotifier() {
    // Listen to auth changes and notify router to refresh
    // In a real app, this would listen to a stream or state management system
  }
  
  // Method to manually refresh the router (used after login/logout)
  void refresh() {
    notifyListeners();
  }
}

