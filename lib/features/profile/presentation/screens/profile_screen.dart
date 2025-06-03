import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ecodine/core/utils/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  static List<String> _selectedPreferences = [];
  
  static List<String> get selectedPreferences => _selectedPreferences;
  
  static Future<void> loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    _selectedPreferences = prefs.getStringList('dietary_preferences') ?? [];
  }
  
  static Future<void> savePreferences() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('dietary_preferences', _selectedPreferences);
  }

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    await ProfileScreen.loadPreferences();
    setState(() {});
  }

  Future<void> _updatePreferences(String preference, bool isSelected) async {
    setState(() {
      if (isSelected) {
        ProfileScreen._selectedPreferences.add(preference);
      } else {
        ProfileScreen._selectedPreferences.remove(preference);
      }
    });
    await ProfileScreen.savePreferences();
  }

  // Mock data for user profile
  final Map<String, dynamic> _userProfile = {
    'name': 'John Doe',
    'email': 'john.doe@example.com',
    'phone': '+1234567890',
    'address': '123 Main St, City, Country',
    'sustainabilityScore': 85,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(),
            SizedBox(height: 24.h),
            _buildProfileDetails(),
            const SizedBox(height: 24),
            const Text('Dietary Preferences', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: AppConstants.dietaryPreferences.map((preference) {
                final selected = ProfileScreen._selectedPreferences.contains(preference);
                return FilterChip(
                  label: Text(preference),
                  selected: selected,
                  onSelected: (isSelected) => _updatePreferences(preference, isSelected),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            Text('Selected: ${ProfileScreen._selectedPreferences.join(", ")}', style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    final theme = Theme.of(context);
    return Row(
      children: [
        CircleAvatar(
          radius: 40.r,
          backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
          child: Icon(
            Icons.person,
            size: 40.w,
            color: theme.colorScheme.primary,
          ),
        ),
        SizedBox(width: 16.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _userProfile['name'],
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              _userProfile['email'],
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProfileDetails() {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Contact Information',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.h),
        Text('Phone: ${_userProfile['phone']}'),
        Text('Address: ${_userProfile['address']}'),
        SizedBox(height: 16.h),
        Text(
          'Sustainability Score',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.h),
        Text('Score: ${_userProfile['sustainabilityScore']}'),
      ],
    );
  }
} 