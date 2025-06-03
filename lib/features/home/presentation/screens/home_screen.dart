import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/app_config.dart';
import '../../../../core/utils/constants.dart';
import 'package:ecodine/features/menu/presentation/screens/menu_screen.dart';
import 'package:ecodine/features/orders/presentation/screens/orders_screen.dart';
import 'package:ecodine/features/profile/presentation/screens/profile_screen.dart';
import '../../../recommendations/data/mock_recommendations.dart';
import '../../../recommendations/domain/models/recommendation_model.dart';
import '../../../recommendations/presentation/widgets/recommendation_card.dart';
import '../../data/mock_offers.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  
  // Mock data for recommendations
  final List<Map<String, dynamic>> _featuredItems = [
    {
      'name': 'Green Bowl Restaurant',
      'image': 'assets/images/restaurant1.jpg',
      'rating': 4.8,
      'cuisine': 'Healthy & Organic',
      'distance': '1.2 km',
      'sustainability': 'High',
      'price': '₹₹',
    },
    {
      'name': 'Sustainable Bites',
      'image': 'assets/images/restaurant2.jpg',
      'rating': 4.6,
      'cuisine': 'Fusion',
      'distance': '0.8 km',
      'sustainability': 'Very High',
      'price': '₹₹₹',
    },
    {
      'name': 'Local Harvest',
      'image': 'assets/images/restaurant3.jpg',
      'rating': 4.5,
      'cuisine': 'Farm-to-Table',
      'distance': '2.1 km',
      'sustainability': 'High',
      'price': '₹₹',
    },
  ];
  
  // Mock data for nearby restaurants
  final List<Map<String, dynamic>> _nearbyRestaurants = [
    {
      'name': 'EcoFriendly Cafe',
      'image': 'assets/images/restaurant4.jpg',
      'rating': 4.3,
      'cuisine': 'Cafe',
      'distance': '0.5 km',
      'sustainability': 'Medium',
      'price': '₹',
    },
    {
      'name': 'Organic Express',
      'image': 'assets/images/restaurant5.jpg',
      'rating': 4.2,
      'cuisine': 'Fast Food',
      'distance': '1.0 km',
      'sustainability': 'Medium',
      'price': '₹',
    },
    {
      'name': 'Nature\'s Plate',
      'image': 'assets/images/restaurant6.jpg',
      'rating': 4.7,
      'cuisine': 'Vegan',
      'distance': '1.5 km',
      'sustainability': 'Very High',
      'price': '₹₹',
    },
    {
      'name': 'Fresh Roots',
      'image': 'assets/images/restaurant7.jpg',
      'rating': 4.4,
      'cuisine': 'Salads & Bowls',
      'distance': '1.8 km',
      'sustainability': 'High',
      'price': '₹₹',
    },
  ];
  
  // Mock sustainability metrics
  final List<Map<String, dynamic>> _sustainabilityMetrics = [
    {
      'title': 'Carbon Footprint',
      'value': '35% reduction',
      'icon': Icons.co2,
      'color': Colors.green,
    },
    {
      'title': 'Food Waste',
      'value': '42% reduction',
      'icon': Icons.delete_outline,
      'color': Colors.orange,
    },
    {
      'title': 'Water Usage',
      'value': '28% reduction',
      'icon': Icons.water_drop_outlined,
      'color': Colors.blue,
    },
  ];
  
  // Mock parking information
  final List<Map<String, dynamic>> _parkingInfo = [
    {
      'name': 'Central Parking',
      'distance': '0.3 km',
      'availableSpots': 12,
      'evCharging': true,
    },
    {
      'name': 'Market Parking',
      'distance': '0.7 km',
      'availableSpots': 8,
      'evCharging': false,
    },
  ];
  
  String userType = 'regular'; // For prototype, can be 'student', 'new', or 'regular'
  
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _currentIndex == 0 
            ? Text(AppConstants.appName) 
            : Text(_getAppBarTitle()),
        centerTitle: _currentIndex != 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => context.push(AppConstants.notificationsRoute),
          ),
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => context.push(AppConstants.profileRoute),
          ),
        ],
        bottom: _currentIndex == 0 ? PreferredSize(
          preferredSize: Size.fromHeight(60.h),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search for restaurants, cuisine...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 0.h),
                filled: true,
                fillColor: Theme.of(context).colorScheme.surface,
              ),
            ),
          ),
        ) : null,
      ),
      body: _buildBody(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.restaurant_menu_outlined),
            selectedIcon: Icon(Icons.restaurant_menu),
            label: 'Menu',
          ),
          NavigationDestination(
            icon: Icon(Icons.list_alt_outlined),
            selectedIcon: Icon(Icons.list_alt),
            label: 'Orders',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_circle_outlined),
            selectedIcon: Icon(Icons.account_circle),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
  
  String _getAppBarTitle() {
    switch (_currentIndex) {
      case 1:
        return 'Menu';
      case 2:
        return 'Orders';
      case 3:
        return 'Profile';
      default:
        return 'Home';
    }
  }
  
  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return _buildHomeContent();
      case 1:
        return _buildMenuContent();
      case 2:
        return _buildOrdersContent();
      case 3:
        return _buildProfileContent();
      default:
        return _buildHomeContent();
    }
  }
  
  Widget _buildHomeContent() {
    final theme = Theme.of(context);
    
    return RefreshIndicator(
      onRefresh: () async {
        // Simulate refresh
        await Future.delayed(const Duration(seconds: 1));
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Offer Banner
              _buildOfferBanner(),
              // User welcome section
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello, User',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'What would you like to eat today?',
                      style: theme.textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              
              // Quick filters
              SizedBox(
                height: 40.h,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  children: [
                    _buildFilterChip(label: 'All', isSelected: true),
                    SizedBox(width: 8.w),
                    _buildFilterChip(label: 'Nearby'),
                    SizedBox(width: 8.w),
                    _buildFilterChip(label: 'Highly Rated'),
                    SizedBox(width: 8.w),
                    _buildFilterChip(label: 'Sustainable'),
                    SizedBox(width: 8.w),
                    _buildFilterChip(label: 'Budget-Friendly'),
                    SizedBox(width: 8.w),
                    _buildFilterChip(label: 'New'),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              
              // Featured recommendations
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'AI Recommendations',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.push(AppConstants.recommendationsRoute),
                      child: const Text('View All'),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8.h),
              SizedBox(
                height: 220.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  itemCount: _featuredItems.length,
                  itemBuilder: (context, index) {
                    final item = _featuredItems[index];
                    return _buildFeaturedItem(item);
                  },
                ),
              ),
              SizedBox(height: 24.h),
              
              // Sustainability metrics
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  'Sustainability Impact',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              SizedBox(
                height: 100.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  itemCount: _sustainabilityMetrics.length,
                  itemBuilder: (context, index) {
                    final metric = _sustainabilityMetrics[index];
                    return _buildMetricCard(metric);
                  },
                ),
              ),
              SizedBox(height: 24.h),
              
              // Parking & Facilities
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Parking & Facilities',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.push(AppConstants.parkingRoute),
                      child: const Text('View Map'),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8.h),
              SizedBox(
                height: 100.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  itemCount: _parkingInfo.length,
                  itemBuilder: (context, index) {
                    final parking = _parkingInfo[index];
                    return _buildParkingCard(parking);
                  },
                ),
              ),
              SizedBox(height: 24.h),
              
              // Nearby restaurants
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  'Nearby Restaurants',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: _nearbyRestaurants.length,
                itemBuilder: (context, index) {
                  final restaurant = _nearbyRestaurants[index];
                  return _buildRestaurantItem(restaurant);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildMenuContent() {
    return const MenuScreen();
  }
  
  Widget _buildOrdersContent() {
    return const OrdersScreen();
  }
  
  Widget _buildProfileContent() {
    return const ProfileScreen();
  }
  
  Widget _buildFilterChip({required String label, bool isSelected = false}) {
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        // Handle filter selection
      },
      showCheckmark: false,
    );
  }
  
  Widget _buildFeaturedItem(Map<String, dynamic> item) {
    final theme = Theme.of(context);
    
    return Container(
      width: 200.w,
      margin: EdgeInsets.only(right: 12.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => context.push('/restaurant/1'),
        borderRadius: BorderRadius.circular(12.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Restaurant image
            Container(
              height: 120.h,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12.r),
                  topRight: Radius.circular(12.r),
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.restaurant,
                  size: 40.w,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(12.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Restaurant name
                  Text(
                    item['name'],
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  
                  // Cuisine & Distance
                  Row(
                    children: [
                      Icon(
                        Icons.restaurant_menu,
                        size: 14.w,
                        color: theme.colorScheme.secondary,
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Text(
                          item['cuisine'],
                          style: theme.textTheme.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  
                  // Rating & Sustainability
                  Row(
                    children: [
                      Icon(
                        Icons.star,
                        size: 14.w,
                        color: Colors.amber,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        item['rating'].toString(),
                        style: theme.textTheme.bodySmall,
                      ),
                      SizedBox(width: 12.w),
                      Icon(
                        Icons.eco,
                        size: 14.w,
                        color: Colors.green,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        item['sustainability'],
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildRestaurantItem(Map<String, dynamic> restaurant) {
    final theme = Theme.of(context);
    
    return Card(
      margin: EdgeInsets.only(bottom: 12.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: InkWell(
        onTap: () => context.push('/restaurant/1'),
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(12.r),
          child: Row(
            children: [
              // Restaurant image
              Container(
                width: 80.w,
                height: 80.w,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Center(
                  child: Icon(
                    Icons.restaurant,
                    size: 30.w,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              
              // Restaurant details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name and price
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            restaurant['name'],
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          restaurant['price'],
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    
                    // Cuisine
                    Text(
                      restaurant['cuisine'],
                      style: theme.textTheme.bodyMedium,
                    ),
                    SizedBox(height: 4.h),
                    
                    // Rating, sustainability, distance
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          size: 16.w,
                          color: Colors.amber,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          restaurant['rating'].toString(),
                          style: theme.textTheme.bodySmall,
                        ),
                        SizedBox(width: 12.w),
                        Icon(
                          Icons.eco,
                          size: 16.w,
                          color: Colors.green,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          restaurant['sustainability'],
                          style: theme.textTheme.bodySmall,
                        ),
                        SizedBox(width: 12.w),
                        Icon(
                          Icons.location_on,
                          size: 16.w,
                          color: theme.colorScheme.secondary,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          restaurant['distance'],
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildMetricCard(Map<String, dynamic> metric) {
    final theme = Theme.of(context);
    
    return Container(
      width: 150.w,
      margin: EdgeInsets.only(right: 12.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              metric['icon'],
              color: metric['color'],
              size: 24.w,
            ),
            SizedBox(height: 8.h),
            Text(
              metric['title'],
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              metric['value'],
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildParkingCard(Map<String, dynamic> parking) {
    final theme = Theme.of(context);
    
    return Container(
      width: 200.w,
      margin: EdgeInsets.only(right: 12.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Icon(
                  Icons.local_parking,
                  color: theme.colorScheme.primary,
                  size: 20.w,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    parking['name'],
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Icon(
                  Icons.location_on,
                  size: 16.w,
                  color: theme.colorScheme.secondary,
                ),
                SizedBox(width: 4.w),
                Text(
                  parking['distance'],
                  style: theme.textTheme.bodySmall,
                ),
                SizedBox(width: 12.w),
                Icon(
                  Icons.local_parking,
                  size: 16.w,
                  color: Colors.blue,
                ),
                SizedBox(width: 4.w),
                Text(
                  '${parking['availableSpots']} spots',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
            SizedBox(height: 4.h),
            if (parking['evCharging'])
              Row(
                children: [
                  Icon(
                    Icons.ev_station,
                    size: 16.w,
                    color: Colors.green,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    'EV Charging Available',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildOfferBanner() {
    final offer = MockOffers.getOffer(userType: userType);
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Offer Details'),
            content: Text(offer),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Close'),
              ),
            ],
          ),
        );
      },
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 20.w),
        decoration: BoxDecoration(
          color: Colors.orange[100],
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.local_offer, color: Colors.orange[800]),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                offer,
                style: TextStyle(
                  color: Colors.orange[900],
                  fontWeight: FontWeight.bold,
                  fontSize: 16.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

