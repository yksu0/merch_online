import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';

enum UserRole { owner, staff }

class SidebarNavigation extends StatefulWidget {
  final UserRole userRole;
  final int selectedIndex;
  final Function(int) onItemTapped;
  final bool isCollapsed;
  final VoidCallback onToggleCollapse;

  const SidebarNavigation({
    super.key,
    required this.userRole,
    required this.selectedIndex,
    required this.onItemTapped,
    this.isCollapsed = false,
    required this.onToggleCollapse,
  });

  @override
  State<SidebarNavigation> createState() => _SidebarNavigationState();
}

class _SidebarNavigationState extends State<SidebarNavigation> {
  List<NavigationItem> get _navigationItems {
    if (widget.userRole == UserRole.owner) {
      // Owner Navigation: Dashboard, Orders, Menu, Analytics, Staff Management, Tracking, Profile
      return [
        NavigationItem(
          icon: Icons.dashboard,
          label: 'Dashboard',
          index: 0,
        ),
        NavigationItem(
          icon: Icons.receipt_long,
          label: 'Orders',
          index: 1,
        ),
        NavigationItem(
          icon: Icons.restaurant_menu,
          label: 'Menu Management',
          index: 2,
        ),
        NavigationItem(
          icon: Icons.analytics,
          label: 'Analytics & Reports',
          index: 3,
        ),
        NavigationItem(
          icon: Icons.people,
          label: 'Staff Management',
          index: 4,
        ),
        NavigationItem(
          icon: Icons.local_shipping,
          label: 'Delivery Tracking',
          index: 5,
        ),
        NavigationItem(
          icon: Icons.person,
          label: 'Profile & Settings',
          index: 6,
        ),
      ];
    } else {
      // Staff Navigation: Orders, Menu (limited), Tracking, Profile - No Dashboard, Analytics, Staff Management
      return [
        NavigationItem(
          icon: Icons.receipt_long,
          label: 'Orders Management',
          index: 0,
        ),
        NavigationItem(
          icon: Icons.restaurant_menu,
          label: 'Menu Items',
          index: 1,
        ),
        NavigationItem(
          icon: Icons.local_shipping,
          label: 'Delivery Tracking',
          index: 2,
        ),
        NavigationItem(
          icon: Icons.person,
          label: 'Profile & Settings',
          index: 3,
        ),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: AppColors.evergreen,
      ),
      child: Column(
        children: [
          // Header with logo
          Container(
            height: 100,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.turfGreen,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: AppColors.porcelain,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Image.asset(
                    'assets/images/Logo.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Go Tawee Merchant',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: AppColors.porcelain,
                    fontWeight: AppTypography.bold,
                  ),
                ),
              ],
            ),
          ),
          
          // User role indicator
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: widget.userRole == UserRole.owner 
                ? AppColors.merchantSuccess.withOpacity(0.2)
                : AppColors.merchantInfo.withOpacity(0.2),
            child: Text(
              widget.userRole == UserRole.owner ? 'Owner Access' : 'Staff Access',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.porcelain,
                fontWeight: AppTypography.semiBold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          // Navigation items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _navigationItems.length,
              itemBuilder: (context, index) {
                final item = _navigationItems[index];
                final isSelected = widget.selectedIndex == item.index;
                
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.porcelain.withOpacity(0.15) : null,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ListTile(
                    leading: Icon(
                      item.icon,
                      color: isSelected ? AppColors.porcelain : AppColors.porcelain.withOpacity(0.7),
                      size: 24,
                    ),
                    title: Text(
                      item.label,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: isSelected ? AppColors.porcelain : AppColors.porcelain.withOpacity(0.8),
                        fontWeight: isSelected ? AppTypography.semiBold : AppTypography.regular,
                      ),
                    ),
                    onTap: () {
                      widget.onItemTapped(item.index);
                      Navigator.pop(context); // Close drawer
                    },
                    dense: true,
                    visualDensity: VisualDensity.compact,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  ),
                );
              },
            ),
          ),
          
          // Divider
          Container(
            height: 1,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            color: AppColors.porcelain.withOpacity(0.2),
          ),
          
          // Sign out button
          Container(
            padding: const EdgeInsets.all(16),
            child: ListTile(
              leading: Icon(
                Icons.logout,
                color: AppColors.merchantError.withOpacity(0.8),
                size: 24,
              ),
              title: Text(
                'Sign Out',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.merchantError.withOpacity(0.8),
                  fontWeight: AppTypography.medium,
                ),
              ),
              onTap: () {
                Navigator.pop(context); // Close drawer first
                // Show sign out dialog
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
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/',
                            (route) => false,
                          );
                        },
                        child: Text(
                          'Sign Out',
                          style: TextStyle(color: AppColors.merchantError),
                        ),
                      ),
                    ],
                  ),
                );
              },
              dense: true,
              visualDensity: VisualDensity.compact,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
          ),
        ],
      ),
    );
  }
  }

class NavigationItem {
  final IconData icon;
  final String label;
  final int index;

  NavigationItem({
    required this.icon,
    required this.label,
    required this.index,
  });
}