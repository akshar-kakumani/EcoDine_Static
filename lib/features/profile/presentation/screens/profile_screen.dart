import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ecodine/core/utils/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:ecodine/features/profile/domain/models/user_model.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  static List<String> _selectedPreferences = [];
  static User? _currentUser;
  
  static List<String> get selectedPreferences => _selectedPreferences;
  static User? get currentUser => _currentUser;
  
  static Future<void> loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    _selectedPreferences = prefs.getStringList('dietary_preferences') ?? [];
    final userJson = prefs.getString('user_data');
    if (userJson != null) {
      _currentUser = User.fromJson(Map<String, dynamic>.from(
        Map<String, dynamic>.from(prefs.getString('user_data') as Map)
      ));
    } else {
      _currentUser = User(
        id: '1',
        name: 'User',
        email: 'user@example.com',
      );
    }
  }
  
  static Future<void> savePreferences() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('dietary_preferences', _selectedPreferences);
    if (_currentUser != null) {
      await prefs.setString('user_data', _currentUser!.toJson().toString());
    }
  }

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  final _imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadPreferences();
    _initializeControllers();
  }

  void _initializeControllers() {
    if (ProfileScreen._currentUser != null) {
      _nameController.text = ProfileScreen._currentUser!.name;
      _emailController.text = ProfileScreen._currentUser!.email;
      _weightController.text = ProfileScreen._currentUser!.weight.toString();
      _heightController.text = ProfileScreen._currentUser!.height.toString();
    }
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

  Future<void> _pickImage() async {
    final pickedFile = await _imagePicker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        if (ProfileScreen._currentUser != null) {
          ProfileScreen._currentUser = ProfileScreen._currentUser!.copyWith(
            profilePictureUrl: pickedFile.path,
          );
        }
      });
      await ProfileScreen.savePreferences();
    }
  }

  Future<void> _saveProfile() async {
    if (_formKey.currentState!.validate()) {
      if (ProfileScreen._currentUser != null) {
        ProfileScreen._currentUser = ProfileScreen._currentUser!.copyWith(
          name: _nameController.text,
          email: _emailController.text,
          weight: double.parse(_weightController.text),
          height: double.parse(_heightController.text),
        );
        await ProfileScreen.savePreferences();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated successfully!')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 50.r,
                      backgroundImage: ProfileScreen._currentUser?.profilePictureUrl != null
                          ? FileImage(File(ProfileScreen._currentUser!.profilePictureUrl!))
                          : null,
                      child: ProfileScreen._currentUser?.profilePictureUrl == null
                          ? Icon(Icons.person, size: 50.r)
                          : null,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: CircleAvatar(
                        radius: 20.r,
                        backgroundColor: Theme.of(context).primaryColor,
                        child: IconButton(
                          icon: Icon(Icons.camera_alt, size: 20.r, color: Colors.white),
                          onPressed: _pickImage,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.h),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!value.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _weightController,
                      decoration: const InputDecoration(
                        labelText: 'Weight (kg)',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your weight';
                        }
                        if (double.tryParse(value) == null) {
                          return 'Please enter a valid number';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: TextFormField(
                      controller: _heightController,
                      decoration: const InputDecoration(
                        labelText: 'Height (cm)',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your height';
                        }
                        if (double.tryParse(value) == null) {
                          return 'Please enter a valid number';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              DropdownButtonFormField<String>(
                value: ProfileScreen._currentUser?.activityLevel ?? 'Moderately Active',
                decoration: const InputDecoration(
                  labelText: 'Activity Level',
                  border: OutlineInputBorder(),
                ),
                items: [
                  'Sedentary',
                  'Lightly Active',
                  'Moderately Active',
                  'Very Active',
                ].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null && ProfileScreen._currentUser != null) {
                    setState(() {
                      ProfileScreen._currentUser = ProfileScreen._currentUser!.copyWith(
                        activityLevel: newValue,
                      );
                    });
                    ProfileScreen.savePreferences();
                  }
                },
              ),
              SizedBox(height: 24.h),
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
              SizedBox(height: 24.h),
              if (ProfileScreen._currentUser != null) ...[
                Text(
                  'Sustainability Score: ${ProfileScreen._currentUser!.sustainabilityScore}',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: ProfileScreen._currentUser!.sustainabilityScore / 100,
                  backgroundColor: Colors.grey[200],
                  valueColor: AlwaysStoppedAnimation<Color>(
                    ProfileScreen._currentUser!.sustainabilityScore >= 70
                        ? Colors.green
                        : ProfileScreen._currentUser!.sustainabilityScore >= 40
                            ? Colors.orange
                            : Colors.red,
                  ),
                ),
              ],
              SizedBox(height: 24.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveProfile,
                  child: const Text('Save Profile'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }
} 