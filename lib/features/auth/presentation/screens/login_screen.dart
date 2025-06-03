import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/app_config.dart';
import '../../../../core/utils/constants.dart';

class LoginScreen extends StatefulWidget {
  final bool isRegister;
  final bool isForgotPassword;

  const LoginScreen({
    super.key,
    this.isRegister = false,
    this.isForgotPassword = false,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _nameController = TextEditingController();
  
  bool _isLoading = false;
  bool _showPassword = false;
  bool _showConfirmPassword = false;
  String? _errorMessage;
  
  bool get _isRegisterMode => widget.isRegister;
  bool get _isForgotPasswordMode => widget.isForgotPassword;
  
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _nameController.dispose();
    super.dispose();
  }
  
  void _toggleAuthMode() {
    if (_isRegisterMode) {
      context.go(AppConstants.loginRoute);
    } else {
      context.go(AppConstants.registerRoute);
    }
  }
  
  void _goToForgotPassword() {
    context.go(AppConstants.forgotPasswordRoute);
  }
  
  void _goToLogin() {
    context.go(AppConstants.loginRoute);
  }
  
  Future<void> _submitForm() async {
    // Validate form
    if (!_formKey.currentState!.validate()) {
      return;
    }
    
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    
    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 2));
      
      if (_isForgotPasswordMode) {
        // Handle password reset request
        AppConfig.logger.i('Password reset requested for: ${_emailController.text}');
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Password reset link sent to your email'),
              backgroundColor: Colors.green,
            ),
          );
          context.go(AppConstants.loginRoute);
        }
      } else if (_isRegisterMode) {
        // Handle registration
        AppConfig.logger.i('Registration requested for: ${_emailController.text}');
        
        // Simulate successful registration
        await AppConfig.setAuthenticated(true, token: 'dummy-token');
        
        if (mounted) {
          context.go(AppConstants.homeRoute);
        }
      } else {
        // Handle login
        AppConfig.logger.i('Login requested for: ${_emailController.text}');
        
        // Simulate successful login
        await AppConfig.setAuthenticated(true, token: 'dummy-token');
        
        if (mounted) {
          context.go(AppConstants.homeRoute);
        }
      }
    } catch (e) {
      AppConfig.logger.e('Authentication error: $e');
      setState(() {
        _errorMessage = 'Authentication failed. Please try again.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // App Logo
                  Icon(
                    Icons.eco_rounded,
                    color: theme.colorScheme.primary,
                    size: 80.w,
                  ),
                  SizedBox(height: 16.h),
                  
                  // App Name
                  Text(
                    AppConstants.appName,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.displaySmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  
                  // Page Title
                  Text(
                    _isForgotPasswordMode
                        ? 'Reset Password'
                        : (_isRegisterMode ? 'Create Account' : 'Welcome Back'),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge,
                  ),
                  SizedBox(height: 40.h),
                  
                  // Error Message
                  if (_errorMessage != null) ...[
                    Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.error.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        _errorMessage!,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.error,
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                  ],
                  
                  // Name Field (Register Only)
                  if (_isRegisterMode) ...[
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Full Name',
                        prefixIcon: Icon(Icons.person),
                      ),
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your name';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.h),
                  ],
                  
                  // Email Field
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      // Basic email validation
                      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),
                  
                  // Password Field (Not shown for Forgot Password)
                  if (!_isForgotPasswordMode) ...[
                    TextFormField(
                      controller: _passwordController,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: const Icon(Icons.lock),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _showPassword ? Icons.visibility_off : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _showPassword = !_showPassword;
                            });
                          },
                        ),
                      ),
                      obscureText: !_showPassword,
                      textInputAction: _isRegisterMode ? TextInputAction.next : TextInputAction.done,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (_isRegisterMode && value.length < 8) {
                          return 'Password must be at least 8 characters';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.h),
                  ],
                  
                  // Confirm Password Field (Register Only)
                  if (_isRegisterMode) ...[
                    TextFormField(
                      controller: _confirmPasswordController,
                      decoration: InputDecoration(
                        labelText: 'Confirm Password',
                        prefixIcon: const Icon(Icons.lock),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _showConfirmPassword ? Icons.visibility_off : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _showConfirmPassword = !_showConfirmPassword;
                            });
                          },
                        ),
                      ),
                      obscureText: !_showConfirmPassword,
                      textInputAction: TextInputAction.done,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please confirm your password';
                        }
                        if (value != _passwordController.text) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.h),
                  ],
                  
                  // Forgot Password Link (Login Only)
                  if (!_isRegisterMode && !_isForgotPasswordMode) ...[
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: _goToForgotPassword,
                        child: const Text('Forgot Password?'),
                      ),
                    ),
                    SizedBox(height: 16.h),
                  ],
                  
                  // Submit Button
                  SizedBox(
                    height: 56.h,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _submitForm,
                      child: _isLoading
                          ? CircularProgressIndicator(
                              color: theme.colorScheme.onPrimary,
                            )
                          : Text(
                              _isForgotPasswordMode
                                  ? 'Reset Password'
                                  : (_isRegisterMode ? 'Register' : 'Login'),
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.onPrimary,
                              ),
                            ),
                    ),
                  ),
                  SizedBox(height: 24.h),
                  
                  // Toggle Auth Mode
                  if (!_isForgotPasswordMode) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _isRegisterMode
                              ? 'Already have an account?'
                              : 'Don\'t have an account?',
                          style: theme.textTheme.bodyMedium,
                        ),
                        TextButton(
                          onPressed: _toggleAuthMode,
                          child: Text(
                            _isRegisterMode ? 'Login' : 'Register',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  
                  // Back to Login (Forgot Password Only)
                  if (_isForgotPasswordMode) ...[
                    TextButton(
                      onPressed: _goToLogin,
                      child: const Text('Back to Login'),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

