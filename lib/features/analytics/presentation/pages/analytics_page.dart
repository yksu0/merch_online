import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/common_widgets.dart';

class AnalyticsPage extends ConsumerStatefulWidget {
  const AnalyticsPage({super.key});

  @override
  ConsumerState<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends ConsumerState<AnalyticsPage> {
  String _selectedPeriod = 'Today';
  
  final List<String> _periods = ['Today', 'This Week', 'This Month', 'This Year'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.porcelain,
      appBar: AppBar(
        title: Text(
          'Analytics & Reports',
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
          PopupMenuButton<String>(
            onSelected: (period) {
              setState(() {
                _selectedPeriod = period;
              });
            },
            itemBuilder: (context) => _periods.map((period) => 
              PopupMenuItem(
                value: period,
                child: Text(period),
              )
            ).toList(),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _selectedPeriod,
                    style: TextStyle(
                      color: AppColors.turfGreen,
                      fontWeight: AppTypography.semiBold,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(Icons.arrow_drop_down, color: AppColors.turfGreen),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.containerPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Revenue Overview
              _buildRevenueOverview(),
              
              const SizedBox(height: AppDimensions.sectionSpacing),
              
              // Order Statistics
              _buildOrderStatistics(),
              
              const SizedBox(height: AppDimensions.sectionSpacing),
              
              // Popular Items
              _buildPopularItems(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRevenueOverview() {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.trending_up,
                color: AppColors.merchantSuccess,
                size: AppDimensions.iconLg,
              ),
              const SizedBox(width: AppDimensions.elementSpacing),
              Text(
                'Revenue Overview',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.semiBold,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.componentSpacing),
          
          // Main Revenue Display
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppDimensions.componentSpacing),
            decoration: BoxDecoration(
              color: AppColors.turfGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
            ),
            child: Column(
              children: [
                Text(
                  '₱4,256.80',
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    color: AppColors.turfGreen,
                    fontWeight: AppTypography.bold,
                  ),
                ),
                const SizedBox(height: AppDimensions.elementSpacing / 2),
                Text(
                  'Total Revenue ($_selectedPeriod)',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.statusOffline,
                  ),
                ),
                const SizedBox(height: AppDimensions.elementSpacing),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.arrow_upward,
                      color: AppColors.merchantSuccess,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '+12.5% vs last period',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.merchantSuccess,
                        fontWeight: AppTypography.semiBold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderStatistics() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Order Statistics',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColors.evergreen,
            fontWeight: AppTypography.semiBold,
          ),
        ),
        
        const SizedBox(height: AppDimensions.componentSpacing),
        
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                icon: Icons.receipt_long,
                title: 'Total Orders',
                value: '142',
                change: '+8.3%',
                isPositive: true,
              ),
            ),
            const SizedBox(width: AppDimensions.elementSpacing),
            Expanded(
              child: _buildStatCard(
                icon: Icons.currency_exchange,
                title: 'Avg Order Value',
                value: '₱29.98',
                change: '+5.2%',
                isPositive: true,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: AppDimensions.elementSpacing),
        
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                icon: Icons.schedule,
                title: 'Avg Prep Time',
                value: '18 min',
                change: '-2.1%',
                isPositive: true,
              ),
            ),
            const SizedBox(width: AppDimensions.elementSpacing),
            Expanded(
              child: _buildStatCard(
                icon: Icons.star,
                title: 'Customer Rating',
                value: '4.8',
                change: '+0.2%',
                isPositive: true,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPopularItems() {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.local_fire_department,
                color: AppColors.merchantWarning,
                size: AppDimensions.iconLg,
              ),
              const SizedBox(width: AppDimensions.elementSpacing),
              Text(
                'Popular Items',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.semiBold,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.componentSpacing),
          
          ..._getPopularItems().map((item) => _buildPopularItemRow(item)).toList(),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    required String change,
    required bool isPositive,
  }) {
    return AppCard(
      padding: const EdgeInsets.all(AppDimensions.componentSpacing),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: AppColors.merchantInfo,
            size: AppDimensions.iconMd,
          ),
          const SizedBox(height: AppDimensions.elementSpacing),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppColors.evergreen,
              fontWeight: AppTypography.bold,
            ),
          ),
          const SizedBox(height: AppDimensions.elementSpacing / 2),
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.statusOffline,
            ),
          ),
          const SizedBox(height: AppDimensions.elementSpacing / 2),
          Row(
            children: [
              Icon(
                isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                color: isPositive ? AppColors.merchantSuccess : AppColors.merchantError,
                size: 16,
              ),
              const SizedBox(width: 2),
              Text(
                change,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isPositive ? AppColors.merchantSuccess : AppColors.merchantError,
                  fontWeight: AppTypography.semiBold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPopularItemRow(Map<String, dynamic> item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.componentSpacing),
      child: Row(
        children: [
          Text(
            '${item['rank']}',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.turfGreen,
              fontWeight: AppTypography.bold,
            ),
          ),
          const SizedBox(width: AppDimensions.componentSpacing),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'],
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.evergreen,
                    fontWeight: AppTypography.semiBold,
                  ),
                ),
                Text(
                  '${item['orders']} orders',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.statusOffline,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${item['revenue']}',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.turfGreen,
              fontWeight: AppTypography.semiBold,
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getPopularItems() {
    return [
      {'rank': 1, 'name': 'Pad Thai', 'orders': 45, 'revenue': '₱697.50'},
      {'rank': 2, 'name': 'Green Curry', 'orders': 32, 'revenue': '₱528.00'},
      {'rank': 3, 'name': 'Tom Yum Soup', 'orders': 28, 'revenue': '₱224.00'},
      {'rank': 4, 'name': 'Fried Rice', 'orders': 24, 'revenue': '₱294.00'},
      {'rank': 5, 'name': 'Spring Rolls', 'orders': 19, 'revenue': '₱128.25'},
    ];
  }
}