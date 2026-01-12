import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../models/user_model.dart';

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
      // Owner Navigation: Dashboard, Menu, Analytics, Staff Management, Profile & Settings
      return [
        NavigationItem(
          icon: Icons.dashboard,
          label: 'Dashboard',
          index: 0,
        ),
        NavigationItem(
          icon: Icons.restaurant_menu,
          label: 'Menu Management',
          index: 1,
        ),
        NavigationItem(
          icon: Icons.analytics,
          label: 'Analytics & Reports',
          index: 2,
        ),
        NavigationItem(
          icon: Icons.people,
          label: 'Staff Management',
          index: 3,
        ),
        NavigationItem(
          icon: Icons.person,
          label: 'Profile & Settings',
          index: 4,
        ),
      ];
    } else {
      // Staff Navigation: Dashboard, Menu Items, Orders, Profile & Settings
      return [
        NavigationItem(
          icon: Icons.dashboard,
          label: 'Dashboard',
          index: 0,
        ),
        NavigationItem(
          icon: Icons.restaurant_menu,
          label: 'Menu Items',
          index: 1,
        ),
        NavigationItem(
          icon: Icons.receipt_long,
          label: 'Orders',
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
    return SafeArea(
      child: Container(
        width: 280,
        decoration: BoxDecoration(
          color: AppColors.evergreen,
        ),
        child: Column(
          children: [
            // Header with logo
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: AppColors.porcelain.withOpacity(0.1),
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.porcelain,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Image.asset(
                      'assets/images/Logo.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Go Tawee',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.lightGold,
                      fontWeight: AppTypography.bold,
                    ),
                  ),
                ],
              ),
            ),
            
            // Navigation items
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(top: 8),
                itemCount: _navigationItems.length,
                itemBuilder: (context, index) {
                  final item = _navigationItems[index];
                  final isSelected = widget.selectedIndex == item.index;
                  
                  return Container(
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.evergreen.withOpacity(0.5) : null,
                      border: Border(
                        left: BorderSide(
                          color: isSelected ? AppColors.amberFlame : Colors.transparent,
                          width: 4,
                        ),
                      ),
                    ),
                    child: ListTile(
                      leading: Icon(
                        item.icon,
                        color: AppColors.porcelain,
                        size: 22,
                      ),
                      title: Text(
                        item.label,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.porcelain,
                          fontWeight: isSelected ? AppTypography.semiBold : AppTypography.regular,
                        ),
                      ),
                      onTap: () {
                        widget.onItemTapped(item.index);
                        Navigator.pop(context); // Close drawer
                      },
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                  );
                },
              ),
            ),
            
            // Sign out button
            Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: AppColors.porcelain.withOpacity(0.1),
                    width: 1,
                  ),
                ),
              ),
              child: ListTile(
                leading: Icon(
                  Icons.logout,
                  color: AppColors.porcelain,
                  size: 22,
                ),
                title: Text(
                  'Sign Out',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.porcelain,
                    fontWeight: AppTypography.regular,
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
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),
          ],
        ),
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