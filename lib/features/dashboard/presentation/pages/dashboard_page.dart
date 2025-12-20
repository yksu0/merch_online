import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/common_widgets.dart';

class DashboardPage extends ConsumerStatefulWidget {
  const DashboardPage({super.key});

  @override
  ConsumerState<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends ConsumerState<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.containerPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Section
          AppCard(
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppColors.turfGreen,
                    borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
                  ),
                  child: const Icon(
                    Icons.dashboard,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
                const SizedBox(width: AppDimensions.componentSpacing),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome to Dashboard',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: AppColors.evergreen,
                          fontWeight: AppTypography.semiBold,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.elementSpacing / 2),
                      Text(
                        'Your restaurant overview and quick stats',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.statusOffline,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppDimensions.sectionSpacing),

          // Quick Stats Grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: AppDimensions.componentSpacing,
            crossAxisSpacing: AppDimensions.componentSpacing,
            childAspectRatio: 1.3,
            children: [
              _buildStatCard(
                icon: Icons.shopping_cart,
                title: 'Today\'s Orders',
                value: '24',
                color: AppColors.merchantSuccess,
              ),
              _buildStatCard(
                icon: Icons.attach_money,
                title: 'Daily Revenue',
                value: '₱1,247.50',
                color: AppColors.turfGreen,
              ),
              _buildStatCard(
                icon: Icons.trending_up,
                title: 'Pending Orders',
                value: '8',
                color: AppColors.merchantWarning,
              ),
              _buildStatCard(
                icon: Icons.restaurant_menu,
                title: 'Menu Items',
                value: '42',
                color: AppColors.merchantInfo,
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.sectionSpacing),

          // Recent Orders Section
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Recent Orders',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppColors.evergreen,
                        fontWeight: AppTypography.semiBold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Navigate to orders page
                      },
                      child: Text(
                        'View All',
                        style: TextStyle(color: AppColors.turfGreen),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.componentSpacing),
                _buildOrderItem('Order #1234', 'John Doe', '₱35.50', 'Preparing'),
                const Divider(),
                _buildOrderItem('Order #1235', 'Jane Smith', '₱42.75', 'Ready'),
                const Divider(),
                _buildOrderItem('Order #1236', 'Mike Johnson', '₱19.25', 'Delivered'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return AppCard(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
            ),
            child: Icon(
              icon,
              color: color,
              size: 24,
            ),
          ),
          const SizedBox(height: AppDimensions.elementSpacing),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.evergreen,
              fontWeight: AppTypography.bold,
            ),
          ),
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.statusOffline,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItem(String orderNumber, String customerName, String amount, String status) {
    Color statusColor;
    switch (status) {
      case 'Preparing':
        statusColor = AppColors.merchantWarning;
        break;
      case 'Ready':
        statusColor = AppColors.merchantInfo;
        break;
      case 'Delivered':
        statusColor = AppColors.merchantSuccess;
        break;
      default:
        statusColor = AppColors.statusOffline;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.elementSpacing),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  orderNumber,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.evergreen,
                    fontWeight: AppTypography.semiBold,
                  ),
                ),
                Text(
                  customerName,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.statusOffline,
                  ),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.turfGreen,
              fontWeight: AppTypography.semiBold,
            ),
          ),
          const SizedBox(width: AppDimensions.componentSpacing),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.elementSpacing,
              vertical: AppDimensions.elementSpacing / 2,
            ),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppDimensions.cardRadius / 2),
            ),
            child: Text(
              status,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: statusColor,
                fontWeight: AppTypography.semiBold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}