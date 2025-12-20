import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/common_widgets.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.porcelain,
      appBar: AppBar(
        title: Text(
          'Profile & Settings',
          style: TextStyle(
            color: AppColors.evergreen,
            fontWeight: AppTypography.semiBold,
          ),
        ),
        backgroundColor: AppColors.porcelain,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu, color: AppColors.evergreen),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.edit, color: AppColors.turfGreen),
            onPressed: _editProfile,
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.containerPadding),
          child: Column(
            children: [
              // Profile Header
              _buildProfileHeader(),
              
              const SizedBox(height: AppDimensions.sectionSpacing),
              
              // Restaurant Info
              _buildRestaurantInfo(),
              
              const SizedBox(height: AppDimensions.sectionSpacing),
              
              // Settings Sections
              _buildSettingsSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return AppCard(
      child: Column(
        children: [
          // Profile Picture
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: AppColors.turfGreen,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadowMedium,
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.person,
              size: 50,
              color: Colors.white,
            ),
          ),
          
          const SizedBox(height: AppDimensions.componentSpacing),
          
          // User Details
          Text(
            'John Restaurant Owner',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppColors.evergreen,
              fontWeight: AppTypography.semiBold,
            ),
          ),
          
          const SizedBox(height: AppDimensions.elementSpacing / 2),
          
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.componentSpacing,
              vertical: AppDimensions.elementSpacing / 2,
            ),
            decoration: BoxDecoration(
              color: AppColors.turfGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppDimensions.cardRadius / 2),
            ),
            child: Text(
              'Restaurant Owner',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.turfGreen,
                fontWeight: AppTypography.semiBold,
              ),
            ),
          ),
          
          const SizedBox(height: AppDimensions.elementSpacing),
          
          Text(
            'john@gotaweerestaurant.com',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.statusOffline,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRestaurantInfo() {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.restaurant,
                color: AppColors.turfGreen,
                size: AppDimensions.iconLg,
              ),
              const SizedBox(width: AppDimensions.elementSpacing),
              Text(
                'Restaurant Information',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.semiBold,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.componentSpacing),
          
          _buildInfoRow(Icons.store, 'Restaurant Name', 'Go Tawee Thai Kitchen'),
          _buildInfoRow(Icons.location_on, 'Address', '123 Main St, Downtown'),
          _buildInfoRow(Icons.phone, 'Phone', '+1 (555) 123-4567'),
          _buildInfoRow(Icons.schedule, 'Hours', '11:00 AM - 10:00 PM'),
          _buildInfoRow(Icons.star, 'Rating', '4.8 (245 reviews)'),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.componentSpacing),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.merchantInfo,
            size: 20,
          ),
          const SizedBox(width: AppDimensions.elementSpacing),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.statusOffline,
                    fontWeight: AppTypography.semiBold,
                  ),
                ),
                const SizedBox(height: AppDimensions.elementSpacing / 4),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.evergreen,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection() {
    return Column(
      children: [
        // Account Settings
        _buildSettingsCard(
          'Account Settings',
          Icons.settings,
          [
            _buildSettingsTile(Icons.edit, 'Edit Profile', _editProfile),
            _buildSettingsTile(Icons.lock, 'Change Password', _changePassword),
            _buildSettingsTile(Icons.notifications, 'Notifications', _manageNotifications),
            _buildSettingsTile(Icons.privacy_tip, 'Privacy Settings', _privacySettings),
          ],
        ),
        
        const SizedBox(height: AppDimensions.componentSpacing),
        
        // Business Settings
        _buildSettingsCard(
          'Business Settings',
          Icons.business,
          [
            _buildSettingsTile(Icons.schedule, 'Operating Hours', _manageHours),
            _buildSettingsTile(Icons.delivery_dining, 'Delivery Settings', _deliverySettings),
            _buildSettingsTile(Icons.payment, 'Payment Methods', _paymentSettings),
            _buildSettingsTile(Icons.local_offer, 'Promotions', _managePromotions),
          ],
        ),
        
        const SizedBox(height: AppDimensions.componentSpacing),
        
        // Support & Others
        _buildSettingsCard(
          'Support & Others',
          Icons.help,
          [
            _buildSettingsTile(Icons.help_center, 'Help Center', _helpCenter),
            _buildSettingsTile(Icons.contact_support, 'Contact Support', _contactSupport),
            _buildSettingsTile(Icons.info, 'About', _aboutApp),
            _buildSettingsTile(Icons.logout, 'Sign Out', _signOut, isDestructive: true),
          ],
        ),
      ],
    );
  }

  Widget _buildSettingsCard(String title, IconData titleIcon, List<Widget> children) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                titleIcon,
                color: AppColors.turfGreen,
                size: AppDimensions.iconMd,
              ),
              const SizedBox(width: AppDimensions.elementSpacing),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.semiBold,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.componentSpacing),
          
          ...children,
        ],
      ),
    );
  }

  Widget _buildSettingsTile(
    IconData icon,
    String title,
    VoidCallback onTap, {
    bool isDestructive = false,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius / 2),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppDimensions.componentSpacing,
            horizontal: AppDimensions.elementSpacing,
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: isDestructive ? AppColors.merchantError : AppColors.merchantInfo,
                size: 20,
              ),
              const SizedBox(width: AppDimensions.componentSpacing),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isDestructive ? AppColors.merchantError : AppColors.evergreen,
                  ),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: AppColors.statusOffline,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _editProfile() {
    // TODO: Navigate to edit profile page
  }

  void _changePassword() {
    // TODO: Navigate to change password page
  }

  void _manageNotifications() {
    // TODO: Navigate to notification settings
  }

  void _privacySettings() {
    // TODO: Navigate to privacy settings
  }

  void _manageHours() {
    // TODO: Navigate to operating hours management
  }

  void _deliverySettings() {
    // TODO: Navigate to delivery settings
  }

  void _paymentSettings() {
    // TODO: Navigate to payment methods
  }

  void _managePromotions() {
    // TODO: Navigate to promotions management
  }

  void _helpCenter() {
    // TODO: Navigate to help center
  }

  void _contactSupport() {
    // TODO: Navigate to contact support
  }

  void _aboutApp() {
    // TODO: Show about app dialog
  }

  void _signOut() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Go back to login
            },
            child: Text(
              'Sign Out',
              style: TextStyle(color: AppColors.merchantError),
            ),
          ),
        ],
      ),
    );
  }
}