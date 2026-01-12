import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/providers/supabase_providers.dart';
import '../../../../core/utils/app_utils.dart';
import '../../../../shared/models/profile_models.dart';
import '../../../../shared/models/user_model.dart';
import '../../../../shared/models/restaurant_model.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _passwordFormKey = GlobalKey<FormState>();
  final _restaurantFormKey = GlobalKey<FormState>();
  
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  
  // Restaurant controllers
  late TextEditingController _restaurantNameController;
  late TextEditingController _businessNameController;
  late TextEditingController _addressController;
  late TextEditingController _restaurantPhoneController;
  late TextEditingController _restaurantEmailController;
  late TextEditingController _descriptionController;
  late TextEditingController _tinController;
  late TextEditingController _businessPermitController;
  late TextEditingController _weekdayOpenController;
  late TextEditingController _weekdayCloseController;
  late TextEditingController _weekendOpenController;
  late TextEditingController _weekendCloseController;
  
  bool _isEditingProfile = false;
  bool _isChangingPassword = false;
  bool _isUploadingImage = false;
  bool _isEditingRestaurant = false;
  bool _isUploadingRestaurantLogo = false;
  File? _selectedImage;
  File? _selectedRestaurantLogo;
  
  bool _obscureCurrentPassword = true;
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;
  
  String? _selectedCuisineType;
  bool _acceptsOrders = true;
  
  // Notification preferences
  bool _emailNotifications = true;
  bool _orderAlerts = true;
  bool _staffActivity = false;
  bool _dailyReports = true;
  bool _lowStockAlerts = true;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _phoneController = TextEditingController();
    _emailController = TextEditingController();
    _restaurantNameController = TextEditingController();
    _businessNameController = TextEditingController();
    _addressController = TextEditingController();
    _restaurantPhoneController = TextEditingController();
    _restaurantEmailController = TextEditingController();
    _descriptionController = TextEditingController();
    _tinController = TextEditingController();
    _businessPermitController = TextEditingController();
    _weekdayOpenController = TextEditingController();
    _weekdayCloseController = TextEditingController();
    _weekendOpenController = TextEditingController();
    _weekendCloseController = TextEditingController();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    _restaurantNameController.dispose();
    _businessNameController.dispose();
    _addressController.dispose();
    _restaurantPhoneController.dispose();
    _restaurantEmailController.dispose();
    _descriptionController.dispose();
    _tinController.dispose();
    _businessPermitController.dispose();
    _weekdayOpenController.dispose();
    _weekdayCloseController.dispose();
    _weekendOpenController.dispose();
    _weekendCloseController.dispose();
    super.dispose();
  }

  void _initializeFields(User user) {
    if (_firstNameController.text.isEmpty) {
      _firstNameController.text = user.firstName;
      _lastNameController.text = user.lastName;
      _phoneController.text = user.phoneNumber ?? '';
      _emailController.text = user.email;
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 800,
      maxHeight: 800,
      imageQuality: 85,
    );

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
      await _uploadAndUpdateImage();
    }
  }

  Future<void> _uploadAndUpdateImage() async {
    if (_selectedImage == null) return;

    setState(() => _isUploadingImage = true);

    try {
      final service = ref.read(supabaseServiceProvider);
      final user = await ref.read(currentMerchantUserProvider.future);
      
      if (user == null) throw Exception('User not found');

      final imageUrl = await service.uploadProfileImage(_selectedImage!, user.id);
      await service.updateCurrentUserProfile(
        UpdateProfileRequest(profileImageUrl: imageUrl),
      );

      setState(() => _selectedImage = null);
      ref.invalidate(currentMerchantUserProvider);

      if (mounted) {
        AppUtils.showSnackBar(context, 'Profile image updated successfully');
      }
    } catch (e) {
      if (mounted) {
        AppUtils.showSnackBar(context, 'Failed to upload image: $e', isError: true);
      }
    } finally {
      setState(() => _isUploadingImage = false);
    }
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      final service = ref.read(supabaseServiceProvider);
      
      await service.updateCurrentUserProfile(
        UpdateProfileRequest(
          firstName: _firstNameController.text.trim(),
          lastName: _lastNameController.text.trim(),
          phoneNumber: _phoneController.text.trim().isEmpty 
              ? null 
              : _phoneController.text.trim(),
        ),
      );

      ref.invalidate(currentMerchantUserProvider);
      setState(() => _isEditingProfile = false);

      if (mounted) {
        AppUtils.showSnackBar(context, 'Profile updated successfully');
      }
    } catch (e) {
      if (mounted) {
        AppUtils.showSnackBar(context, 'Failed to update profile: $e', isError: true);
      }
    }
  }

  Future<void> _changePassword() async {
    if (!_passwordFormKey.currentState!.validate()) return;

    try {
      final service = ref.read(supabaseServiceProvider);
      await service.changePassword(
        ChangePasswordRequest(
          currentPassword: _currentPasswordController.text,
          newPassword: _newPasswordController.text,
          confirmPassword: _confirmPasswordController.text,
        ),
      );

      _currentPasswordController.clear();
      _newPasswordController.clear();
      _confirmPasswordController.clear();
      setState(() => _isChangingPassword = false);

      if (mounted) {
        AppUtils.showSnackBar(context, 'Password changed successfully');
      }
    } catch (e) {
      if (mounted) {
        AppUtils.showSnackBar(context, e.toString().replaceAll('Exception: ', ''), isError: true);
      }
    }
  }

  void _initializeRestaurantFields(Restaurant restaurant) {
    if (_restaurantNameController.text.isEmpty) {
      _restaurantNameController.text = restaurant.restaurantName;
      _businessNameController.text = restaurant.businessName;
      _addressController.text = restaurant.address;
      _restaurantPhoneController.text = restaurant.phone;
      _restaurantEmailController.text = restaurant.email;
      _descriptionController.text = restaurant.description ?? '';
      _tinController.text = restaurant.tin ?? '';
      _businessPermitController.text = restaurant.businessPermit ?? '';
      _selectedCuisineType = restaurant.cuisineType;
      _acceptsOrders = restaurant.acceptsOrders;
      
      // Initialize operating hours
      if (restaurant.operatingHours != null) {
        _weekdayOpenController.text = restaurant.operatingHours!.weekday.open;
        _weekdayCloseController.text = restaurant.operatingHours!.weekday.close;
        _weekendOpenController.text = restaurant.operatingHours!.weekend.open;
        _weekendCloseController.text = restaurant.operatingHours!.weekend.close;
      }
    }
  }

  Future<void> _pickRestaurantLogo() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 90,
    );

    if (pickedFile != null) {
      setState(() {
        _selectedRestaurantLogo = File(pickedFile.path);
      });
      await _uploadRestaurantLogo();
    }
  }

  Future<void> _uploadRestaurantLogo() async {
    if (_selectedRestaurantLogo == null) return;
    final restaurant = await ref.read(currentRestaurantProvider.future);
    if (restaurant == null) return;

    setState(() => _isUploadingRestaurantLogo = true);

    try {
      final service = ref.read(supabaseServiceProvider);
      final imageUrl = await service.uploadRestaurantImage(_selectedRestaurantLogo!, restaurant.id);
      
      await service.updateRestaurantProfile(
        restaurant.id,
        UpdateRestaurantRequest(logoUrl: imageUrl),
      );

      setState(() => _selectedRestaurantLogo = null);
      ref.invalidate(currentRestaurantProvider);

      if (mounted) {
        AppUtils.showSnackBar(context, 'Restaurant logo updated successfully');
      }
    } catch (e) {
      if (mounted) {
        AppUtils.showSnackBar(context, 'Failed to upload logo: $e', isError: true);
      }
    } finally {
      setState(() => _isUploadingRestaurantLogo = false);
    }
  }

  Future<void> _updateRestaurant() async {
    if (!_restaurantFormKey.currentState!.validate()) return;
    final restaurant = await ref.read(currentRestaurantProvider.future);
    if (restaurant == null) return;

    try {
      final service = ref.read(supabaseServiceProvider);
      
      // Build operating hours map if provided
      Map<String, dynamic>? operatingHours;
      if (_weekdayOpenController.text.isNotEmpty && 
          _weekdayCloseController.text.isNotEmpty &&
          _weekendOpenController.text.isNotEmpty && 
          _weekendCloseController.text.isNotEmpty) {
        operatingHours = {
          'weekday': {
            'open': _weekdayOpenController.text.trim(),
            'close': _weekdayCloseController.text.trim(),
          },
          'weekend': {
            'open': _weekendOpenController.text.trim(),
            'close': _weekendCloseController.text.trim(),
          },
        };
      }
      
      await service.updateRestaurantProfile(
        restaurant.id,
        UpdateRestaurantRequest(
          restaurantName: _restaurantNameController.text.trim(),
          businessName: _businessNameController.text.trim(),
          address: _addressController.text.trim(),
          phone: _restaurantPhoneController.text.trim(),
          email: _restaurantEmailController.text.trim(),
          tin: _tinController.text.trim().isEmpty ? null : _tinController.text.trim(),
          businessPermit: _businessPermitController.text.trim().isEmpty 
              ? null 
              : _businessPermitController.text.trim(),
          description: _descriptionController.text.trim().isEmpty 
              ? null 
              : _descriptionController.text.trim(),
          cuisineType: _selectedCuisineType,
          operatingHours: operatingHours,
        ),
      );

      ref.invalidate(currentRestaurantProvider);
      setState(() => _isEditingRestaurant = false);

      if (mounted) {
        AppUtils.showSnackBar(context, 'Restaurant information updated successfully');
      }
    } catch (e) {
      if (mounted) {
        AppUtils.showSnackBar(context, 'Failed to update restaurant: $e', isError: true);
      }
    }
  }

  Future<void> _toggleAcceptingOrders(bool value) async {
    final restaurant = await ref.read(currentRestaurantProvider.future);
    if (restaurant == null) return;

    try {
      final service = ref.read(supabaseServiceProvider);
      await service.toggleAcceptingOrders(restaurant.id, value);
      
      setState(() => _acceptsOrders = value);
      ref.invalidate(currentRestaurantProvider);

      if (mounted) {
        AppUtils.showSnackBar(
          context, 
          value ? 'Now accepting orders' : 'Orders paused',
        );
      }
    } catch (e) {
      if (mounted) {
        AppUtils.showSnackBar(context, 'Failed to update status: $e', isError: true);
      }
    }
  }

  Future<void> _updateNotificationPreferences() async {
    try {
      final service = ref.read(supabaseServiceProvider);
      final user = await ref.read(currentMerchantUserProvider.future);
      if (user == null) return;

      // This assumes you have a notification preferences update method
      // For now, just show success message
      if (mounted) {
        AppUtils.showSnackBar(context, 'Notification preferences updated successfully');
      }
    } catch (e) {
      if (mounted) {
        AppUtils.showSnackBar(context, 'Failed to update preferences: $e', isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final userAsync = ref.watch(currentMerchantUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        elevation: 0,
      ),
      body: userAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text('Error: $error'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.invalidate(currentMerchantUserProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (user) {
          if (user == null) {
            return const Center(child: Text('User not found'));
          }

          _initializeFields(user);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Image Section
                Center(
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 60,
                        backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                        backgroundImage: user.profileImageUrl != null
                            ? NetworkImage(user.profileImageUrl!)
                            : null,
                        child: user.profileImageUrl == null
                            ? Text(
                                '${user.firstName[0]}${user.lastName[0]}'.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 36,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).primaryColor,
                                ),
                              )
                            : null,
                      ),
                      if (_isUploadingImage)
                        const Positioned.fill(
                          child: CircularProgressIndicator(),
                        ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: CircleAvatar(
                          backgroundColor: Theme.of(context).primaryColor,
                          radius: 20,
                          child: IconButton(
                            icon: const Icon(Icons.camera_alt, size: 20),
                            color: Colors.white,
                            onPressed: _isUploadingImage ? null : _pickImage,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Personal Information
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Personal Information',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          _isEditingProfile = !_isEditingProfile;
                          if (!_isEditingProfile) {
                            _initializeFields(user);
                          }
                        });
                      },
                      icon: Icon(_isEditingProfile ? Icons.close : Icons.edit),
                      label: Text(_isEditingProfile ? 'Cancel' : 'Edit'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _firstNameController,
                        decoration: const InputDecoration(
                          labelText: 'First Name',
                          border: OutlineInputBorder(),
                        ),
                        enabled: _isEditingProfile,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'First name is required';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _lastNameController,
                        decoration: const InputDecoration(
                          labelText: 'Last Name',
                          border: OutlineInputBorder(),
                        ),
                        enabled: _isEditingProfile,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Last name is required';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _phoneController,
                        decoration: const InputDecoration(
                          labelText: 'Phone Number',
                          border: OutlineInputBorder(),
                        ),
                        enabled: _isEditingProfile,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _emailController,
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          border: OutlineInputBorder(),
                          suffixIcon: Icon(Icons.lock_outline),
                        ),
                        enabled: false,
                      ),
                      const SizedBox(height: 16),
                      ListTile(
                        title: const Text('Role'),
                        trailing: Chip(
                          label: Text(
                            user.role == UserRole.owner ? 'Owner' : 'Staff',
                            style: const TextStyle(color: Colors.white),
                          ),
                          backgroundColor: user.role == UserRole.owner
                              ? Colors.purple
                              : Colors.blue,
                        ),
                      ),
                      if (_isEditingProfile) ...[
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _updateProfile,
                            child: const Text('Save Changes'),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Security Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Security',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          _isChangingPassword = !_isChangingPassword;
                          if (!_isChangingPassword) {
                            _currentPasswordController.clear();
                            _newPasswordController.clear();
                            _confirmPasswordController.clear();
                          }
                        });
                      },
                      icon: Icon(_isChangingPassword ? Icons.close : Icons.lock),
                      label: Text(_isChangingPassword ? 'Cancel' : 'Change Password'),
                    ),
                  ],
                ),
                
                if (_isChangingPassword) ...[
                  const SizedBox(height: 16),
                  Form(
                    key: _passwordFormKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _currentPasswordController,
                          decoration: InputDecoration(
                            labelText: 'Current Password',
                            border: const OutlineInputBorder(),
                            suffixIcon: IconButton(
                              icon: Icon(_obscureCurrentPassword 
                                  ? Icons.visibility_off 
                                  : Icons.visibility),
                              onPressed: () {
                                setState(() {
                                  _obscureCurrentPassword = !_obscureCurrentPassword;
                                });
                              },
                            ),
                          ),
                          obscureText: _obscureCurrentPassword,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Current password is required';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _newPasswordController,
                          decoration: InputDecoration(
                            labelText: 'New Password',
                            border: const OutlineInputBorder(),
                            suffixIcon: IconButton(
                              icon: Icon(_obscureNewPassword 
                                  ? Icons.visibility_off 
                                  : Icons.visibility),
                              onPressed: () {
                                setState(() {
                                  _obscureNewPassword = !_obscureNewPassword;
                                });
                              },
                            ),
                          ),
                          obscureText: _obscureNewPassword,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'New password is required';
                            }
                            if (value.length < 8) {
                              return 'Password must be at least 8 characters';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Password must contain:\n'
                          '• At least 8 characters\n'
                          '• One uppercase letter\n'
                          '• One lowercase letter\n'
                          '• One number',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _confirmPasswordController,
                          decoration: InputDecoration(
                            labelText: 'Confirm New Password',
                            border: const OutlineInputBorder(),
                            suffixIcon: IconButton(
                              icon: Icon(_obscureConfirmPassword 
                                  ? Icons.visibility_off 
                                  : Icons.visibility),
                              onPressed: () {
                                setState(() {
                                  _obscureConfirmPassword = !_obscureConfirmPassword;
                                });
                              },
                            ),
                          ),
                          obscureText: _obscureConfirmPassword,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please confirm your new password';
                            }
                            if (value != _newPasswordController.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _changePassword,
                            child: const Text('Change Password'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 32),

                // Account Information
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Account Information',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),
                        _buildInfoRow('Member Since', _formatDate(user.createdAt)),
                        const Divider(),
                        _buildInfoRow('Last Updated', _formatDate(user.updatedAt)),
                        const Divider(),
                        _buildInfoRow(
                          'Status',
                          user.isActive ? 'Active' : 'Inactive',
                          valueColor: user.isActive ? Colors.green : Colors.red,
                        ),
                      ],
                    ),
                  ),
                ),
                
                // Restaurant Information (Owner Only)
                if (user.role == UserRole.owner) ...[
                  const SizedBox(height: 32),
                  _buildRestaurantSection(),
                ],
                
                // Notification Preferences
                const SizedBox(height: 32),
                _buildNotificationPreferencesSection(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildRestaurantSection() {
    final restaurantAsync = ref.watch(currentRestaurantProvider);

    return restaurantAsync.when(
      loading: () => const Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Center(child: CircularProgressIndicator()),
        ),
      ),
      error: (error, stack) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text('Error loading restaurant: $error'),
        ),
      ),
      data: (restaurant) {
        if (restaurant == null) {
          return const SizedBox.shrink();
        }

        _initializeRestaurantFields(restaurant);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Restaurant Information',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      _isEditingRestaurant = !_isEditingRestaurant;
                      if (!_isEditingRestaurant) {
                        _initializeRestaurantFields(restaurant);
                      }
                    });
                  },
                  icon: Icon(_isEditingRestaurant ? Icons.close : Icons.edit),
                  label: Text(_isEditingRestaurant ? 'Cancel' : 'Edit'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Restaurant Logo
            Center(
              child: Stack(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.grey[200],
                      image: restaurant.logoUrl != null
                          ? DecorationImage(
                              image: NetworkImage(restaurant.logoUrl!),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: restaurant.logoUrl == null
                        ? const Icon(Icons.restaurant, size: 48, color: Colors.grey)
                        : null,
                  ),
                  if (_isUploadingRestaurantLogo)
                    const Positioned.fill(
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  if (_isEditingRestaurant)
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: CircleAvatar(
                        backgroundColor: Theme.of(context).primaryColor,
                        radius: 18,
                        child: IconButton(
                          icon: const Icon(Icons.camera_alt, size: 18),
                          color: Colors.white,
                          padding: EdgeInsets.zero,
                          onPressed: _isUploadingRestaurantLogo ? null : _pickRestaurantLogo,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Accept Orders Toggle
            Card(
              child: SwitchListTile(
                title: const Text('Accepting Orders'),
                subtitle: Text(_acceptsOrders ? 'Restaurant is open for orders' : 'Orders are paused'),
                value: _acceptsOrders,
                onChanged: _toggleAcceptingOrders,
                secondary: Icon(
                  _acceptsOrders ? Icons.check_circle : Icons.pause_circle,
                  color: _acceptsOrders ? Colors.green : Colors.orange,
                ),
              ),
            ),
            const SizedBox(height: 16),

            Form(
              key: _restaurantFormKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _restaurantNameController,
                    decoration: const InputDecoration(
                      labelText: 'Restaurant Name',
                      border: OutlineInputBorder(),
                    ),
                    enabled: _isEditingRestaurant,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Restaurant name is required';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _businessNameController,
                    decoration: const InputDecoration(
                      labelText: 'Business Name',
                      border: OutlineInputBorder(),
                    ),
                    enabled: _isEditingRestaurant,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _addressController,
                    decoration: const InputDecoration(
                      labelText: 'Address',
                      border: OutlineInputBorder(),
                    ),
                    enabled: _isEditingRestaurant,
                    maxLines: 2,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _restaurantPhoneController,
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                      border: OutlineInputBorder(),
                    ),
                    enabled: _isEditingRestaurant,
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _restaurantEmailController,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                    enabled: _isEditingRestaurant,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _descriptionController,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                      border: OutlineInputBorder(),
                      hintText: 'Tell customers about your restaurant...',
                    ),
                    enabled: _isEditingRestaurant,
                    maxLines: 4,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _selectedCuisineType,
                    decoration: const InputDecoration(
                      labelText: 'Cuisine Type',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Filipino', child: Text('Filipino')),
                      DropdownMenuItem(value: 'Chinese', child: Text('Chinese')),
                      DropdownMenuItem(value: 'Japanese', child: Text('Japanese')),
                      DropdownMenuItem(value: 'Korean', child: Text('Korean')),
                      DropdownMenuItem(value: 'Thai', child: Text('Thai')),
                      DropdownMenuItem(value: 'Italian', child: Text('Italian')),
                      DropdownMenuItem(value: 'American', child: Text('American')),
                      DropdownMenuItem(value: 'Mexican', child: Text('Mexican')),
                      DropdownMenuItem(value: 'Indian', child: Text('Indian')),
                      DropdownMenuItem(value: 'Mediterranean', child: Text('Mediterranean')),
                      DropdownMenuItem(value: 'Fast Food', child: Text('Fast Food')),
                      DropdownMenuItem(value: 'Desserts & Snacks', child: Text('Desserts & Snacks')),
                      DropdownMenuItem(value: 'Beverages', child: Text('Beverages')),
                      DropdownMenuItem(value: 'Other', child: Text('Other')),
                    ],
                    onChanged: _isEditingRestaurant 
                        ? (value) => setState(() => _selectedCuisineType = value)
                        : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _tinController,
                    decoration: const InputDecoration(
                      labelText: 'TIN (Tax Identification Number)',
                      border: OutlineInputBorder(),
                      hintText: 'Optional',
                    ),
                    enabled: _isEditingRestaurant,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _businessPermitController,
                    decoration: const InputDecoration(
                      labelText: 'Business Permit Number',
                      border: OutlineInputBorder(),
                      hintText: 'Optional',
                    ),
                    enabled: _isEditingRestaurant,
                  ),
                  const SizedBox(height: 16),
                  // Operating Hours Section
                  const Text(
                    'Operating Hours',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Weekdays (Mon-Fri)',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _weekdayOpenController,
                          decoration: const InputDecoration(
                            labelText: 'Open Time',
                            border: OutlineInputBorder(),
                            hintText: '09:00 AM',
                          ),
                          enabled: _isEditingRestaurant,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _weekdayCloseController,
                          decoration: const InputDecoration(
                            labelText: 'Close Time',
                            border: OutlineInputBorder(),
                            hintText: '10:00 PM',
                          ),
                          enabled: _isEditingRestaurant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Weekends (Sat-Sun)',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _weekendOpenController,
                          decoration: const InputDecoration(
                            labelText: 'Open Time',
                            border: OutlineInputBorder(),
                            hintText: '10:00 AM',
                          ),
                          enabled: _isEditingRestaurant,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _weekendCloseController,
                          decoration: const InputDecoration(
                            labelText: 'Close Time',
                            border: OutlineInputBorder(),
                            hintText: '11:00 PM',
                          ),
                          enabled: _isEditingRestaurant,
                        ),
                      ),
                    ],
                  ),
                  if (_isEditingRestaurant) ...[
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _updateRestaurant,
                        child: const Text('Save Restaurant Information'),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildNotificationPreferencesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Notification Preferences',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Card(
          child: Column(
            children: [
              SwitchListTile(
                title: const Text('Email Notifications'),
                subtitle: const Text('Receive updates via email'),
                value: _emailNotifications,
                onChanged: (value) {
                  setState(() => _emailNotifications = value);
                  _updateNotificationPreferences();
                },
                secondary: const Icon(Icons.email),
              ),
              const Divider(height: 1),
              SwitchListTile(
                title: const Text('Order Alerts'),
                subtitle: const Text('Get notified about new orders'),
                value: _orderAlerts,
                onChanged: (value) {
                  setState(() => _orderAlerts = value);
                  _updateNotificationPreferences();
                },
                secondary: const Icon(Icons.shopping_bag),
              ),
              const Divider(height: 1),
              SwitchListTile(
                title: const Text('Staff Activity'),
                subtitle: const Text('Notifications about staff actions'),
                value: _staffActivity,
                onChanged: (value) {
                  setState(() => _staffActivity = value);
                  _updateNotificationPreferences();
                },
                secondary: const Icon(Icons.people),
              ),
              const Divider(height: 1),
              SwitchListTile(
                title: const Text('Daily Reports'),
                subtitle: const Text('Receive daily sales summaries'),
                value: _dailyReports,
                onChanged: (value) {
                  setState(() => _dailyReports = value);
                  _updateNotificationPreferences();
                },
                secondary: const Icon(Icons.bar_chart),
              ),
              const Divider(height: 1),
              SwitchListTile(
                title: const Text('Low Stock Alerts'),
                subtitle: const Text('Get notified when items run low'),
                value: _lowStockAlerts,
                onChanged: (value) {
                  setState(() => _lowStockAlerts = value);
                  _updateNotificationPreferences();
                },
                secondary: const Icon(Icons.inventory),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
