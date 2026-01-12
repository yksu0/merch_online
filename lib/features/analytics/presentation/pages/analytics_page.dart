import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';

class AnalyticsPage extends ConsumerStatefulWidget {
  const AnalyticsPage({super.key});

  @override
  ConsumerState<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends ConsumerState<AnalyticsPage> {
  String _selectedPeriod = 'today';
  String _selectedCategory = 'all';
  String _selectedItemType = 'all';

  final List<Map<String, String>> _periods = [
    {'id': 'today', 'label': 'Today'},
    {'id': 'yesterday', 'label': 'Yesterday'},
    {'id': 'week', 'label': 'This Week'},
    {'id': 'month', 'label': 'This Month'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.porcelain,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.turfGreen,
        child: const Icon(Icons.download, color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildPeriodFilters(),
            _buildCategoryFilters(),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _buildSalesOverviewCards(),
                  const SizedBox(height: 16),
                  _buildRevenueTrendCard(),
                  const SizedBox(height: 16),
                  _buildOrderTrendsCard(),
                  const SizedBox(height: 16),
                  _buildExtendedAnalyticsGrid(),
                  const SizedBox(height: 16),
                  _buildSalesByCategoryCard(),
                  const SizedBox(height: 16),
                  _buildSalesOrdersTrendCard(),
                  const SizedBox(height: 16),
                  _buildBusinessInsightsCard(),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPeriodFilters() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _periods.length,
              itemBuilder: (context, index) {
                final period = _periods[index];
                final isSelected = period['id'] == _selectedPeriod;

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _PeriodChip(
                    label: period['label']!,
                    isSelected: isSelected,
                    onTap: () {
                      setState(() {
                        _selectedPeriod = period['id']!;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () {},
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'More Filters',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.turfGreen,
                        fontWeight: AppTypography.semiBold,
                      ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.expand_more,
                  color: AppColors.turfGreen,
                  size: 20,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilters() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Category:',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.semiBold,
                ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _FilterChip(
                label: 'All',
                isSelected: _selectedCategory == 'all',
                onTap: () => setState(() => _selectedCategory = 'all'),
              ),
              _FilterChip(
                label: 'Main Course',
                isSelected: _selectedCategory == 'main',
                onTap: () => setState(() => _selectedCategory = 'main'),
              ),
              _FilterChip(
                label: 'Appetizers',
                isSelected: _selectedCategory == 'appetizers',
                onTap: () => setState(() => _selectedCategory = 'appetizers'),
              ),
              _FilterChip(
                label: 'Desserts',
                isSelected: _selectedCategory == 'desserts',
                onTap: () => setState(() => _selectedCategory = 'desserts'),
              ),
              _FilterChip(
                label: 'Beverages',
                isSelected: _selectedCategory == 'beverages',
                onTap: () => setState(() => _selectedCategory = 'beverages'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Item Type:',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.semiBold,
                ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _FilterChip(
                label: 'All Items',
                isSelected: _selectedItemType == 'all',
                onTap: () => setState(() => _selectedItemType = 'all'),
              ),
              _FilterChip(
                label: 'Combo Meals',
                isSelected: _selectedItemType == 'combo',
                onTap: () => setState(() => _selectedItemType = 'combo'),
              ),
              _FilterChip(
                label: 'With Variants',
                isSelected: _selectedItemType == 'variants',
                onTap: () => setState(() => _selectedItemType = 'variants'),
              ),
              _FilterChip(
                label: 'Top 20%',
                isSelected: _selectedItemType == 'top20',
                onTap: () => setState(() => _selectedItemType = 'top20'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSalesOverviewCards() {
    return Column(
      children: [
        _AnalyticsMetricCard(
          icon: Icons.trending_up,
          iconBg: AppColors.turfGreen.withOpacity(0.15),
          iconColor: AppColors.turfGreen,
          label: 'Total Sales',
          value: '₱12,540',
          changeLabel: '12.5% vs yesterday',
          positive: true,
        ),
        const SizedBox(height: 12),
        _AnalyticsMetricCard(
          icon: Icons.receipt_long,
          iconBg: AppColors.amberFlame.withOpacity(0.15),
          iconColor: AppColors.amberFlame,
          label: 'Total Orders',
          value: '48',
          changeLabel: '8.3% vs yesterday',
          positive: true,
        ),
        const SizedBox(height: 12),
        _AnalyticsMetricCard(
          icon: Icons.shopping_cart,
          iconBg: AppColors.lightGold.withOpacity(0.2),
          iconColor: AppColors.evergreen,
          label: 'Avg Order Value',
          value: '₱261',
          changeLabel: '4.2% vs yesterday',
          positive: true,
        ),
      ],
    );
  }

  Widget _buildRevenueTrendCard() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Revenue Trend',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.evergreen,
                      fontWeight: AppTypography.bold,
                    ),
              ),
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: AppColors.turfGreen,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Revenue',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.evergreen.withOpacity(0.6),
                        ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _RevenueTrendBar(label: 'Mon', heightFactor: 0.45),
                _RevenueTrendBar(label: 'Tue', heightFactor: 0.62),
                _RevenueTrendBar(label: 'Wed', heightFactor: 0.55),
                _RevenueTrendBar(label: 'Thu', heightFactor: 0.78),
                _RevenueTrendBar(label: 'Fri', heightFactor: 0.85),
                _RevenueTrendBar(label: 'Sat', heightFactor: 0.92),
                _RevenueTrendBar(label: 'Sun', heightFactor: 1.0, isActive: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderTrendsCard() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order Trends',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.bold,
                ),
          ),
          const SizedBox(height: 12),
          const _TrendItem(
            icon: Icons.schedule,
            iconBg: Color(0xFFE4F7EC),
            iconColor: AppColors.turfGreen,
            title: 'Peak Hours',
            value: '12PM - 2PM',
            subtitle: 'Lunch rush',
          ),
          const SizedBox(height: 12),
          const _TrendItem(
            icon: Icons.calendar_today,
            iconBg: Color(0xFFE4F7EC),
            iconColor: AppColors.turfGreen,
            title: 'Busiest Day',
            value: 'Sunday',
            subtitle: 'Average 68 orders',
          ),
          const SizedBox(height: 12),
          const _TrendItem(
            icon: Icons.access_time,
            iconBg: Color(0xFFE4F7EC),
            iconColor: AppColors.turfGreen,
            title: 'Avg Prep Time',
            value: '18 mins',
            subtitle: '-2 min vs last week',
          ),
        ],
      ),
    );
  }

  Widget _buildExtendedAnalyticsGrid() {
    return Column(
      children: [
        _ExtendedAnalyticsCard(
          icon: Icons.account_balance_wallet,
          iconColor: AppColors.turfGreen,
          title: 'TOTAL PROFIT',
          value: '₱8,540',
          badge: '68% margin',
          badgeColor: AppColors.turfGreen,
        ),
        const SizedBox(height: 12),
        _ExtendedAnalyticsCard(
          icon: Icons.groups,
          iconColor: AppColors.turfGreen,
          title: 'TOTAL CUSTOMERS',
          value: '342',
          badge: '42% return rate',
          badgeColor: AppColors.amberFlame,
        ),
        const SizedBox(height: 12),
        _ExtendedAnalyticsCard(
          icon: Icons.star,
          iconColor: AppColors.turfGreen,
          title: 'MOST ORDERED',
          value: 'Chicken Inasal',
          subtitle: '248 orders',
        ),
        const SizedBox(height: 12),
        _ExtendedAnalyticsCard(
          icon: Icons.inventory_2,
          iconColor: AppColors.turfGreen,
          title: 'STOCK VALUE',
          value: '₱45,230',
          badge: '3 items low',
          badgeColor: AppColors.merchantDanger,
        ),
      ],
    );
  }

  Widget _buildSalesByCategoryCard() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Sales by Category',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.evergreen,
                      fontWeight: AppTypography.bold,
                    ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.fullscreen),
                color: AppColors.evergreen.withOpacity(0.6),
                iconSize: 20,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Center(
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: SweepGradient(
                  colors: [
                    AppColors.turfGreen,
                    AppColors.turfGreen.withOpacity(0.7),
                    AppColors.lightGold,
                    AppColors.amberFlame,
                    AppColors.evergreen,
                  ],
                  stops: const [0.0, 0.45, 0.65, 0.83, 1.0],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const _CategoryLegendItem(
            color: AppColors.turfGreen,
            label: 'Main Course',
            percentage: '45%',
          ),
          const SizedBox(height: 8),
          _CategoryLegendItem(
            color: AppColors.lightGold,
            label: 'Appetizers',
            percentage: '20%',
          ),
          const SizedBox(height: 8),
          const _CategoryLegendItem(
            color: AppColors.amberFlame,
            label: 'Desserts',
            percentage: '18%',
          ),
          const SizedBox(height: 8),
          const _CategoryLegendItem(
            color: AppColors.evergreen,
            label: 'Beverages',
            percentage: '17%',
          ),
        ],
      ),
    );
  }

  Widget _buildSalesOrdersTrendCard() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Sales & Orders Trend',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.evergreen,
                      fontWeight: AppTypography.bold,
                    ),
              ),
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: AppColors.turfGreen,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Sales',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.evergreen.withOpacity(0.6),
                        ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: AppColors.amberFlame,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Orders',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.evergreen.withOpacity(0.6),
                        ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: AppColors.porcelain.withOpacity(0.3),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Icon(
                Icons.show_chart,
                size: 48,
                color: AppColors.evergreen.withOpacity(0.3),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBusinessInsightsCard() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.lightbulb,
                color: AppColors.amberFlame,
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                'Business Insights',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.evergreen,
                      fontWeight: AppTypography.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const _InsightItem(
            icon: Icons.trending_up,
            iconBg: Color(0xFFE4F7EC),
            iconColor: AppColors.turfGreen,
            title: 'Strong Growth',
            description: 'Sales increased 12.5% today compared to yesterday. Keep up the momentum!',
            badge: '+12.5%',
            badgeColor: AppColors.amberFlame,
          ),
          const SizedBox(height: 12),
          const _InsightItem(
            icon: Icons.star,
            iconBg: Color(0xFFE4F7EC),
            iconColor: AppColors.turfGreen,
            title: 'Best Seller',
            description: 'Chicken Inasal is your top performer with 248 orders today.',
            badge: '248 orders',
            badgeColor: AppColors.amberFlame,
          ),
          const SizedBox(height: 12),
          const _InsightItem(
            icon: Icons.access_time,
            iconBg: Color(0xFFFFF3D4),
            iconColor: AppColors.amberFlame,
            title: 'Peak Time',
            description: 'Lunch rush (12PM-2PM) generates 40% of daily revenue. Consider adding staff.',
            badge: '40%',
            badgeColor: AppColors.amberFlame,
          ),
          const SizedBox(height: 12),
          const _InsightItem(
            icon: Icons.warning,
            iconBg: Color(0xFFFFE4E6),
            iconColor: AppColors.merchantDanger,
            title: 'Stock Alert',
            description: '3 items are running low on stock. Restock soon to avoid running out.',
            badge: '3 items',
            badgeColor: AppColors.amberFlame,
          ),
        ],
      ),
    );
  }
}

class _PeriodChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _PeriodChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.turfGreen : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isSelected ? Colors.white : AppColors.evergreen,
                fontWeight: isSelected ? AppTypography.semiBold : AppTypography.regular,
              ),
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.turfGreen : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.turfGreen : AppColors.evergreen.withOpacity(0.2),
          ),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isSelected ? Colors.white : AppColors.evergreen,
                fontWeight: isSelected ? AppTypography.semiBold : AppTypography.regular,
              ),
        ),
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

class _AnalyticsMetricCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final String value;
  final String changeLabel;
  final bool positive;

  const _AnalyticsMetricCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.changeLabel,
    required this.positive,
  });

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.evergreen.withOpacity(0.6),
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppColors.evergreen,
                        fontWeight: AppTypography.bold,
                      ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      positive ? Icons.arrow_upward : Icons.arrow_downward,
                      size: 16,
                      color: positive ? AppColors.turfGreen : AppColors.merchantDanger,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        changeLabel,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: positive ? AppColors.turfGreen : AppColors.merchantDanger,
                              fontWeight: AppTypography.semiBold,
                            ),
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
}

class _RevenueTrendBar extends StatelessWidget {
  final String label;
  final double heightFactor;
  final bool isActive;

  const _RevenueTrendBar({
    required this.label,
    required this.heightFactor,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Expanded(
            child: FractionallySizedBox(
              heightFactor: heightFactor,
              alignment: Alignment.bottomCenter,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: isActive ? AppColors.amberFlame : AppColors.turfGreen,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.evergreen.withOpacity(0.6),
                  fontSize: 11,
                ),
          ),
        ],
      ),
    );
  }
}

class _TrendItem extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String value;
  final String subtitle;

  const _TrendItem({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.value,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.porcelain.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.evergreen.withOpacity(0.6),
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.evergreen,
                        fontWeight: AppTypography.bold,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.evergreen.withOpacity(0.6),
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ExtendedAnalyticsCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String value;
  final String? subtitle;
  final String? badge;
  final Color? badgeColor;

  const _ExtendedAnalyticsCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.value,
    this.subtitle,
    this.badge,
    this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.turfGreen,
                      fontWeight: AppTypography.semiBold,
                      letterSpacing: 0.5,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.bold,
                ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.evergreen.withOpacity(0.6),
                  ),
            ),
          ],
          if (badge != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: badgeColor ?? AppColors.turfGreen,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                badge!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: AppTypography.semiBold,
                      fontSize: 11,
                    ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _CategoryLegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final String percentage;

  const _CategoryLegendItem({
    required this.color,
    required this.label,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.evergreen,
                ),
          ),
        ),
        Text(
          percentage,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.evergreen,
                fontWeight: AppTypography.bold,
              ),
        ),
      ],
    );
  }
}

class _InsightItem extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String description;
  final String badge;
  final Color badgeColor;

  const _InsightItem({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.description,
    required this.badge,
    required this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.porcelain.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.turfGreen.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.evergreen,
                              fontWeight: AppTypography.bold,
                            ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: badgeColor,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        badge,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.white,
                              fontWeight: AppTypography.bold,
                              fontSize: 10,
                            ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.evergreen.withOpacity(0.7),
                        height: 1.4,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
