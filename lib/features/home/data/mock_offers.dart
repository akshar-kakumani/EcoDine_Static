class MockOffers {
  static final List<String> offers = [
    '10% off on Vegetarian meals today! 🥗',
    'Free dessert with every order above ₹500! 🍨',
    '20% off for students (show your ID)! 🎓',
    'Flat ₹50 off on your first order! 🎉',
    'Double EcoPoints on sustainable meals! 🌱',
    'Buy 1 Get 1 Free on Masala Dosa! 🥞',
    'Special: 15% off on all Mediterranean dishes! 🥙',
  ];

  static String getOffer({String userType = 'regular'}) {
    final now = DateTime.now();
    final hour = now.hour;
    // Time-based offer
    if (hour >= 12 && hour < 15) {
      return 'Lunch Hour Deal: 12% off on all orders! 🍱';
    }
    // User type-based offer
    if (userType == 'student') {
      return 'Student Special: 20% off on all meals! 🎓';
    } else if (userType == 'new') {
      return 'Welcome! Flat ₹50 off on your first order! 🎉';
    }
    // Default rotating offer
    return offers[now.day % offers.length];
  }
} 