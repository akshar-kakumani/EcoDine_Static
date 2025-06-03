import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/utils/constants.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  // Mock data for menu items
  final List<Map<String, dynamic>> _menuItems = [
    {
      'name': 'Green Salad',
      'price': '₹120',
      'description': 'Fresh and healthy salad with organic vegetables.',
      'image': 'assets/images/salad.jpg',
    },
    {
      'name': 'Vegan Burger',
      'price': '₹150',
      'description': 'Delicious vegan burger with plant-based patty.',
      'image': 'assets/images/burger.jpg',
    },
    {
      'name': 'Smoothie Bowl',
      'price': '₹180',
      'description': 'Nutritious smoothie bowl topped with fruits and nuts.',
      'image': 'assets/images/smoothie.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.calculate),
                label: const Text('Plan a Meal by Budget'),
                onPressed: () => context.push(AppConstants.mealPlannerRoute),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _menuItems.length,
              itemBuilder: (context, index) {
                final item = _menuItems[index];
                return _buildMenuItem(item);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(Map<String, dynamic> item) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: ListTile(
        leading: Container(
          width: 60.w,
          height: 60.w,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Center(
            child: Icon(
              Icons.fastfood,
              size: 30.w,
              color: theme.colorScheme.primary,
            ),
          ),
        ),
        title: Text(
          item['name'],
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(item['description']),
        trailing: Text(
          item['price'],
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
} 