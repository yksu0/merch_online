import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/orders/presentation/pages/orders_page.dart';
import '../../features/menu/presentation/pages/menu_page.dart';
import '../../features/analytics/presentation/pages/analytics_page.dart';
import '../../features/tracking/presentation/pages/tracking_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../widgets/sidebar_navigation.dart';

class MainAppWrapper extends StatefulWidget {
  final UserRole userRole;
  final int initialPageIndex;

  const MainAppWrapper({
    super.key,
    this.userRole = UserRole.owner, // Default to owner for demo
    this.initialPageIndex = 0,
  });

  @override
  State<MainAppWrapper> createState() => _MainAppWrapperState();
}

class _MainAppWrapperState extends State<MainAppWrapper> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialPageIndex;
  }

  List<Widget> get _ownerPages => [
    const DashboardPage(),      // 0 - Dashboard
    const OrdersPage(),         // 1 - Orders  
    const MenuPage(),           // 2 - Menu
    const AnalyticsPage(),      // 3 - Analytics
    _buildStaffManagementPage(), // 4 - Staff Management
    const TrackingPage(),       // 5 - Tracking
    const ProfilePage(),        // 6 - Profile
  ];

  List<Widget> get _staffPages => [
    const OrdersPage(),         // 0 - Orders
    const MenuPage(),           // 1 - Menu  
    const TrackingPage(),       // 2 - Tracking
    const ProfilePage(),        // 3 - Profile
  ];

  Widget get _currentPage {
    final pages = widget.userRole == UserRole.owner ? _ownerPages : _staffPages;
    if (_selectedIndex >= 0 && _selectedIndex < pages.length) {
      return pages[_selectedIndex];
    }
    return pages[0]; // Default to first page
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _buildStaffManagementPage() {
    return Scaffold(
      backgroundColor: AppColors.porcelain,
      appBar: AppBar(
        title: Text(
          'Staff Management',
          style: TextStyle(
            color: AppColors.evergreen,
            fontWeight: AppTypography.semiBold,
          ),
        ),
        backgroundColor: AppColors.porcelain,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.containerPadding),
          child: Column(
            children: [
              // Staff Management Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppDimensions.componentSpacing),
                decoration: BoxDecoration(
                  color: AppColors.turfGreen,
                  borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.people,
                      color: AppColors.porcelain,
                      size: 48,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Staff Management',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppColors.porcelain,
                        fontWeight: AppTypography.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Manage staff accounts, generate invite codes, and monitor activities',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.porcelain.withOpacity(0.9),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: AppDimensions.sectionSpacing),
              
              // Staff Management Features
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: AppDimensions.componentSpacing,
                  crossAxisSpacing: AppDimensions.componentSpacing,
                  childAspectRatio: 1.2,
                  children: [
                    _buildFeatureCard(
                      icon: Icons.person_add,
                      title: 'Generate Invite Code',
                      description: 'Create invite codes for new staff members',
                      color: AppColors.merchantSuccess,
                    ),
                    _buildFeatureCard(
                      icon: Icons.people_outline,
                      title: 'View Staff',
                      description: 'See all active staff members and their roles',
                      color: AppColors.merchantInfo,
                    ),
                    _buildFeatureCard(
                      icon: Icons.history,
                      title: 'Activity Logs',
                      description: 'Monitor all staff activities and actions',
                      color: AppColors.merchantWarning,
                    ),
                    _buildFeatureCard(
                      icon: Icons.settings,
                      title: 'Staff Settings',
                      description: 'Manage permissions and account settings',
                      color: AppColors.statusActive,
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

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
        border: Border.all(
          color: AppColors.statusOffline.withOpacity(0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
              size: 24,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: AppColors.evergreen,
              fontWeight: AppTypography.semiBold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.statusOffline,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  String get _currentPageTitle {
    if (widget.userRole == UserRole.owner) {
      switch (_selectedIndex) {
        case 0: return 'Dashboard';
        case 1: return 'Orders Management';
        case 2: return 'Menu Items';
        case 3: return 'Analytics & Reports';
        case 4: return 'Staff Management';
        case 5: return 'Live Tracking';
        case 6: return 'Profile';
        default: return 'Go Tawee Merchant';
      }
    } else {
      switch (_selectedIndex) {
        case 0: return 'Orders Management';
        case 1: return 'Menu Items';
        case 2: return 'Live Tracking';
        case 3: return 'Profile';
        default: return 'Go Tawee Merchant';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.porcelain,
      appBar: AppBar(
        title: Text(
          _currentPageTitle,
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
      ),
      body: SafeArea(child: _currentPage),
      drawer: SidebarNavigation(
        userRole: widget.userRole,
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
        isCollapsed: false, // Always expanded in drawer
        onToggleCollapse: () {}, // Not needed in drawer
      ),
    );
  }
}