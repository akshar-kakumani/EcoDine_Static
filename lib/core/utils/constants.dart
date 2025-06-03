/// Constants used throughout the application
class AppConstants {
  // App Info
  static const String appName = 'EcoDine';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';
  static const String appDescription = 'AI-Driven Sustainable Food Experience Platform';
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String themeKey = 'app_theme';
  static const String onboardingKey = 'onboarding_completed';
  static const String locationKey = 'last_location';
  
  // API Constants
  static const String baseUrl = 'https://api.ecodine.com';
  static const String apiVersion = 'v1';
  static const int apiTimeoutSeconds = 30;
  
  // Default pagination values
  static const int defaultPageSize = 20;
  static const int defaultPage = 1;
  
  // Routes
  static const String splashRoute = '/splash';
  static const String onboardingRoute = '/onboarding';
  static const String loginRoute = '/login';
  static const String registerRoute = '/register';
  static const String forgotPasswordRoute = '/forgot-password';
  static const String homeRoute = '/home';
  static const String recommendationsRoute = '/recommendations';
  static const String restaurantDetailRoute = '/restaurant/:id';
  static const String menuRoute = '/menu/:id';
  static const String cartRoute = '/cart';
  static const String checkoutRoute = '/checkout';
  static const String ordersRoute = '/orders';
  static const String orderDetailRoute = '/order/:id';
  static const String profileRoute = '/profile';
  static const String settingsRoute = '/settings';
  static const String notificationsRoute = '/notifications';
  static const String sustainabilityRoute = '/sustainability';
  static const String parkingRoute = '/parking';
  static const String vendorRoute = '/vendor';
  static const String vendorDashboardRoute = '/vendor/dashboard';
  static const String vendorMenuRoute = '/vendor/menu';
  static const String vendorOrdersRoute = '/vendor/orders';
  static const String vendorOffersRoute = '/vendor/offers';
  static const String mealPlannerRoute = '/meal-planner';
  
  // Feature Flags
  static const bool enableAiRecommendations = true;
  static const bool enableLiveInventory = true;
  static const bool enableParkingFeatures = true;
  static const bool enableVendorFeatures = true;
  static const bool enableSustainabilityMetrics = true;
  
  // Default Map values
  static const double defaultLatitude = 40.7128;
  static const double defaultLongitude = -74.0060;
  static const double defaultZoomLevel = 14.0;
  
  // Date formats
  static const String dateFormatFull = 'EEEE, MMMM d, yyyy';
  static const String dateFormatShort = 'MMM d, yyyy';
  static const String dateFormatTime = 'h:mm a';
  static const String dateFormatDateTime = 'MMM d, yyyy - h:mm a';
  
  // User Types
  static const String userTypeCustomer = 'customer';
  static const String userTypeVendor = 'vendor';
  static const String userTypeAdmin = 'admin';
  
  // Dietary Preferences
  static const List<String> dietaryPreferences = [
    'Vegetarian',
    'Vegan',
    'Gluten-Free',
    'Dairy-Free',
    'Nut-Free',
    'Keto',
    'Paleo',
    'Low-Carb',
    'Halal',
    'Kosher',
  ];
  
  // Age Brackets
  static const List<String> ageBrackets = [
    'Children (0-12)',
    'Teenagers (13-19)',
    'Young Adults (20-35)',
    'Adults (36-55)',
    'Seniors (56+)',
  ];
  
  // Payment Methods
  static const List<String> paymentMethods = [
    'Credit Card',
    'Debit Card',
    'UPI',
    'Net Banking',
    'Wallet',
    'Cash on Delivery',
  ];
  
  // Sustainability Metrics
  static const List<String> sustainabilityMetrics = [
    'Carbon Footprint',
    'Water Usage',
    'Food Miles',
    'Packaging Waste',
    'Locally Sourced',
    'Organic',
  ];
  
  // Error Messages
  static const String errorGeneric = 'Something went wrong. Please try again.';
  static const String errorConnection = 'No internet connection. Please check your network.';
  static const String errorTimeout = 'Request timed out. Please try again.';
  static const String errorAuthentication = 'Authentication failed. Please log in again.';
  static const String errorAuthorization = 'You are not authorized to perform this action.';
  static const String errorValidation = 'Please check your inputs and try again.';
  static const String errorNotFound = 'The requested resource was not found.';
  static const String errorServer = 'Server error. Please try again later.';
}

