import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/models/user_model.dart';

class ProfilePage extends ConsumerStatefulWidget {
  final UserRole userRole;

  const ProfilePage({
    super.key,
    required this.userRole,
  });

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  final _restaurantNameController = TextEditingController(text: 'Go Tawee');
  final _addressController = TextEditingController(text: '123 Mabuhay Street, Makati City, Metro Manila 1200');
  final _restaurantPhoneController = TextEditingController(text: '+63 2 8123 4567');
  final _restaurantEmailController = TextEditingController(text: 'info@gotawee.ph');
  final _weekdayHoursController = TextEditingController(text: '10:00 AM - 9:00 PM');
  final _weekendHoursController = TextEditingController(text: '9:00 AM - 10:00 PM');

  final _ownerNameController = TextEditingController(text: 'Juan Dela Cruz');
  final _ownerEmailController = TextEditingController(text: 'owner@gotawee.ph');
  final _ownerPhoneController = TextEditingController(text: '+63 917 123 4567');

  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _businessNameController = TextEditingController(text: 'Go Tawee Filipino Cuisine Inc.');
  final _tinController = TextEditingController(text: '123-456-789-000');
  final _permitController = TextEditingController(text: 'BP-2025-12345');

  bool _emailNotifications = true;
  bool _orderAlerts = true;
  bool _staffActivity = false;
  bool _dailyReports = true;
  bool _lowStockAlerts = true;

  bool _obscureCurrentPassword = true;
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _restaurantNameController.dispose();
    _addressController.dispose();
    _restaurantPhoneController.dispose();
    _restaurantEmailController.dispose();
    _weekdayHoursController.dispose();
    _weekendHoursController.dispose();
    _ownerNameController.dispose();
    _ownerEmailController.dispose();
    _ownerPhoneController.dispose();
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    _businessNameController.dispose();
    _tinController.dispose();
    _permitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.porcelain,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildRestaurantProfileSection(),
            const SizedBox(height: 16),
            _buildOwnerAccountSection(),
            const SizedBox(height: 16),
            _buildChangePasswordSection(),
            const SizedBox(height: 16),
            _buildBusinessInformationSection(),
            const SizedBox(height: 16),
            _buildNotificationPreferencesSection(),
            const SizedBox(height: 16),
            _buildDangerZoneSection(),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildRestaurantProfileSection() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Restaurant Profile',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.bold,
                ),
          ),
          const SizedBox(height: 16),
          _FormField(
            label: 'Restaurant Name',
            controller: _restaurantNameController,
          ),
          const SizedBox(height: 16),
          _FormField(
            label: 'Address',
            controller: _addressController,
            maxLines: 3,
          ),
          const SizedBox(height: 16),
          _FormField(
            label: 'Phone Number',
            controller: _restaurantPhoneController,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 16),
          _FormField(
            label: 'Email Address',
            controller: _restaurantEmailController,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          Text(
            'Operating Hours',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.semiBold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Monday - Friday',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.evergreen.withOpacity(0.7),
                ),
          ),
          const SizedBox(height: 4),
          _FormField(
            controller: _weekdayHoursController,
          ),
          const SizedBox(height: 12),
          Text(
            'Saturday - Sunday',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.evergreen.withOpacity(0.7),
                ),
          ),
          const SizedBox(height: 4),
          _FormField(
            controller: _weekendHoursController,
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.turfGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Save Restaurant Profile'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOwnerAccountSection() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Owner Account',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.bold,
                ),
          ),
          const SizedBox(height: 16),
          _FormField(
            label: 'Full Name',
            controller: _ownerNameController,
          ),
          const SizedBox(height: 16),
          _FormField(
            label: 'Email Address',
            controller: _ownerEmailController,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          _FormField(
            label: 'Phone Number',
            controller: _ownerPhoneController,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.turfGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Save Account Info'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChangePasswordSection() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Change Password',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.bold,
                ),
          ),
          const SizedBox(height: 16),
          _PasswordField(
            label: 'Current Password',
            controller: _currentPasswordController,
            obscureText: _obscureCurrentPassword,
            onToggleVisibility: () {
              setState(() {
                _obscureCurrentPassword = !_obscureCurrentPassword;
              });
            },
          ),
          const SizedBox(height: 16),
          _PasswordField(
            label: 'New Password',
            controller: _newPasswordController,
            obscureText: _obscureNewPassword,
            onToggleVisibility: () {
              setState(() {
                _obscureNewPassword = !_obscureNewPassword;
              });
            },
          ),
          const SizedBox(height: 4),
          Text(
            'Minimum 8 characters, include uppercase, lowercase, and numbers',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.evergreen.withOpacity(0.6),
                  fontSize: 11,
                ),
          ),
          const SizedBox(height: 16),
          _PasswordField(
            label: 'Confirm New Password',
            controller: _confirmPasswordController,
            obscureText: _obscureConfirmPassword,
            onToggleVisibility: () {
              setState(() {
                _obscureConfirmPassword = !_obscureConfirmPassword;
              });
            },
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.turfGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Change Password'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBusinessInformationSection() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Business Information',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.bold,
                ),
          ),
          const SizedBox(height: 16),
          _FormField(
            label: 'Registered Business Name',
            controller: _businessNameController,
          ),
          const SizedBox(height: 16),
          _FormField(
            label: 'Tax Identification Number (TIN)',
            controller: _tinController,
          ),
          const SizedBox(height: 16),
          _FormField(
            label: 'Business Permit Number',
            controller: _permitController,
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.turfGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Save Business Info'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationPreferencesSection() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Notification Preferences',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.bold,
                ),
          ),
          const SizedBox(height: 16),
          _NotificationItem(
            title: 'Email Notifications',
            description: 'Receive updates via email',
            value: _emailNotifications,
            onChanged: (value) {
              setState(() {
                _emailNotifications = value;
              });
            },
          ),
          const SizedBox(height: 12),
          _NotificationItem(
            title: 'Order Alerts',
            description: 'Get notified about new orders',
            value: _orderAlerts,
            onChanged: (value) {
              setState(() {
                _orderAlerts = value;
              });
            },
          ),
          const SizedBox(height: 12),
          _NotificationItem(
            title: 'Staff Activity',
            description: 'Notifications for staff login/logout',
            value: _staffActivity,
            onChanged: (value) {
              setState(() {
                _staffActivity = value;
              });
            },
          ),
          const SizedBox(height: 12),
          _NotificationItem(
            title: 'Daily Reports',
            description: 'Receive daily sales summary',
            value: _dailyReports,
            onChanged: (value) {
              setState(() {
                _dailyReports = value;
              });
            },
          ),
          const SizedBox(height: 12),
          _NotificationItem(
            title: 'Low Stock Alerts',
            description: 'Alert when menu items are unavailable',
            value: _lowStockAlerts,
            onChanged: (value) {
              setState(() {
                _lowStockAlerts = value;
              });
            },
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.turfGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Save Preferences'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDangerZoneSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.merchantDanger.withOpacity(0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Danger Zone',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.merchantDanger,
                  fontWeight: AppTypography.bold,
                ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.merchantDanger.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Delete Account',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppColors.evergreen,
                              fontWeight: AppTypography.bold,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Permanently delete your account and all data',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.evergreen.withOpacity(0.7),
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.merchantDanger,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Delete Account'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final Widget child;

  const _SectionCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _FormField extends StatelessWidget {
  final String? label;
  final TextEditingController controller;
  final int maxLines;
  final TextInputType? keyboardType;

  const _FormField({
    this.label,
    required this.controller,
    this.maxLines = 1,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.semiBold,
                ),
          ),
          const SizedBox(height: 8),
        ],
        TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.porcelain.withOpacity(0.5),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppColors.evergreen.withOpacity(0.1),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppColors.evergreen.withOpacity(0.1),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppColors.turfGreen,
                width: 2,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ],
    );
  }
}

class _PasswordField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool obscureText;
  final VoidCallback onToggleVisibility;

  const _PasswordField({
    required this.label,
    required this.controller,
    required this.obscureText,
    required this.onToggleVisibility,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.evergreen,
                fontWeight: AppTypography.semiBold,
              ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscureText,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.porcelain.withOpacity(0.5),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppColors.evergreen.withOpacity(0.1),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppColors.evergreen.withOpacity(0.1),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppColors.turfGreen,
                width: 2,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            suffixIcon: IconButton(
              onPressed: onToggleVisibility,
              icon: Icon(
                obscureText ? Icons.visibility_off : Icons.visibility,
                color: AppColors.evergreen.withOpacity(0.5),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _NotificationItem extends StatelessWidget {
  final String title;
  final String description;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _NotificationItem({
    required this.title,
    required this.description,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.porcelain.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.evergreen,
                        fontWeight: AppTypography.semiBold,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.evergreen.withOpacity(0.7),
                      ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.turfGreen,
          ),
        ],
      ),
    );
  }
}
