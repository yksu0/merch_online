import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';

class StaffOrdersPage extends ConsumerStatefulWidget {
  const StaffOrdersPage({super.key});

  @override
  ConsumerState<StaffOrdersPage> createState() => _StaffOrdersPageState();
}

class _StaffOrdersPageState extends ConsumerState<StaffOrdersPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.porcelain,
      body: Column(
        children: [
          _buildStatsBar(),
          _buildSearchBar(),
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildNewOrdersTab(),
                _buildProgressTab(),
                _buildCompletedTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: _StatCard(
              icon: Icons.pending_actions,
              value: '5',
              label: 'PENDING',
              color: AppColors.turfGreen,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _StatCard(
              icon: Icons.timer,
              value: '6770m',
              label: 'LONGEST WAIT',
              color: AppColors.amberFlame,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _StatCard(
              icon: Icons.check_circle,
              value: '24',
              label: 'TODAY',
              color: AppColors.merchantSuccess,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search by order # or menu item...',
          prefixIcon: Icon(Icons.search, color: AppColors.evergreen.withOpacity(0.5)),
          filled: true,
          fillColor: AppColors.porcelain,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        onChanged: (value) => setState(() {}),
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: _TabButton(
              label: 'New (3)',
              isSelected: _tabController.index == 0,
              color: AppColors.turfGreen,
              onTap: () => _tabController.animateTo(0),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _TabButton(
              label: 'Progress (2)',
              isSelected: _tabController.index == 1,
              color: AppColors.evergreen.withOpacity(0.7),
              onTap: () => _tabController.animateTo(1),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _TabButton(
              label: 'Done',
              isSelected: _tabController.index == 2,
              color: AppColors.evergreen.withOpacity(0.7),
              onTap: () => _tabController.animateTo(2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNewOrdersTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _NewOrderCard(
          orderNumber: '#1024',
          customer: 'Customer #1024',
          timeAgo: '6764m ago',
          items: ['2x Chicken Inasal', '1x Halo-Halo'],
          notes: 'Extra spicy please',
          priority: 'HIGH PRIORITY',
          priorityColor: AppColors.merchantDanger,
        ),
        const SizedBox(height: 12),
        _NewOrderCard(
          orderNumber: '#1025',
          customer: 'Customer #1025',
          timeAgo: '6767m ago',
          items: ['3x Lumpia Shanghai', '2x Calamansi Juice'],
          priority: 'MEDIUM PRIORITY',
          priorityColor: AppColors.amberFlame,
        ),
        const SizedBox(height: 12),
        _NewOrderCard(
          orderNumber: '#1026',
          customer: 'Customer #1026',
          timeAgo: '6770m ago',
          items: ['1x Pancit Canton', '1x Iced Coffee'],
          priority: 'LOW PRIORITY',
          priorityColor: AppColors.turfGreen,
        ),
      ],
    );
  }

  Widget _buildProgressTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _ProgressOrderCard(
          orderNumber: '#1020',
          customer: 'Customer #1020',
          timeAgo: 'Started 10 min ago',
          items: ['2x Adobo', '1x Sisig', '2x Buko Juice'],
          progress: 0.60,
          status: 'Preparing',
        ),
        const SizedBox(height: 12),
        _ProgressOrderCard(
          orderNumber: '#1021',
          customer: 'Customer #1021',
          timeAgo: 'Ready 2 min ago',
          items: ['1x Chicken Inasal', '1x Leche Flan'],
          progress: 1.0,
          status: 'Ready',
        ),
      ],
    );
  }

  Widget _buildCompletedTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _CompletedOrderCard(
          orderNumber: '#1018',
          customer: 'Customer #1018',
          timeAgo: 'Completed 1 hour ago',
          items: ['2x Pancit Canton', '3x Lumpia Shanghai'],
          total: '₱540',
        ),
        const SizedBox(height: 12),
        _CompletedOrderCard(
          orderNumber: '#1019',
          customer: 'Customer #1019',
          timeAgo: 'Completed 1 hour ago',
          items: ['1x Sisig', '1x Halo-Halo', '2x Calamansi Juice'],
          total: '₱350',
        ),
        const SizedBox(height: 12),
        _CompletedOrderCard(
          orderNumber: '#1017',
          customer: 'Customer #1017',
          timeAgo: 'Completed 2 hours ago',
          items: ['2x Chicken Inasal', '2x Buko Juice'],
          total: '₱420',
        ),
      ],
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color color;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.isSelected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? color : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? color : AppColors.evergreen.withOpacity(0.3),
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.evergreen,
            fontWeight: isSelected ? AppTypography.semiBold : AppTypography.regular,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.porcelain,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    color: AppColors.evergreen,
                    fontWeight: AppTypography.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    color: AppColors.evergreen.withOpacity(0.6),
                    fontSize: 9,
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

class _NewOrderCard extends StatelessWidget {
  final String orderNumber;
  final String customer;
  final String timeAgo;
  final List<String> items;
  final String? notes;
  final String priority;
  final Color priorityColor;

  const _NewOrderCard({
    required this.orderNumber,
    required this.customer,
    required this.timeAgo,
    required this.items,
    this.notes,
    required this.priority,
    required this.priorityColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: priorityColor, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.receipt, color: AppColors.evergreen, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Order $orderNumber',
                    style: TextStyle(
                      color: AppColors.evergreen,
                      fontWeight: AppTypography.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: priorityColor,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  priority,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.person, color: AppColors.evergreen.withOpacity(0.6), size: 16),
              const SizedBox(width: 4),
              Text(
                customer,
                style: TextStyle(
                  color: AppColors.evergreen.withOpacity(0.8),
                  fontSize: 13,
                ),
              ),
              const SizedBox(width: 16),
              Icon(Icons.access_time, color: AppColors.evergreen.withOpacity(0.6), size: 16),
              const SizedBox(width: 4),
              Text(
                timeAgo,
                style: TextStyle(
                  color: AppColors.evergreen.withOpacity(0.8),
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  item,
                  style: TextStyle(
                    color: AppColors.evergreen,
                    fontSize: 14,
                  ),
                ),
              )),
          if (notes != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.lightGold.withOpacity(0.2),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: [
                  Icon(Icons.note, color: AppColors.amberFlame, size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      notes!,
                      style: TextStyle(
                        color: AppColors.evergreen,
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.merchantDanger,
                    side: BorderSide(color: AppColors.merchantDanger),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Reject'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.turfGreen,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Accept Order'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProgressOrderCard extends StatelessWidget {
  final String orderNumber;
  final String customer;
  final String timeAgo;
  final List<String> items;
  final double progress;
  final String status;

  const _ProgressOrderCard({
    required this.orderNumber,
    required this.customer,
    required this.timeAgo,
    required this.items,
    required this.progress,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.receipt, color: AppColors.evergreen, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Order $orderNumber',
                    style: TextStyle(
                      color: AppColors.evergreen,
                      fontWeight: AppTypography.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: progress == 1.0 ? AppColors.merchantSuccess : AppColors.amberFlame,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  status,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.person, color: AppColors.evergreen.withOpacity(0.6), size: 16),
              const SizedBox(width: 4),
              Text(
                customer,
                style: TextStyle(
                  color: AppColors.evergreen.withOpacity(0.8),
                  fontSize: 13,
                ),
              ),
              const SizedBox(width: 16),
              Icon(Icons.access_time, color: AppColors.evergreen.withOpacity(0.6), size: 16),
              const SizedBox(width: 4),
              Text(
                timeAgo,
                style: TextStyle(
                  color: AppColors.evergreen.withOpacity(0.8),
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  item,
                  style: TextStyle(
                    color: AppColors.evergreen,
                    fontSize: 14,
                  ),
                ),
              )),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: AppColors.porcelain,
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.turfGreen),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${(progress * 100).toInt()}%',
                style: TextStyle(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: progress == 1.0 ? AppColors.merchantSuccess : AppColors.turfGreen,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(progress == 1.0 ? 'Mark as Served' : 'Mark as Ready'),
            ),
          ),
        ],
      ),
    );
  }
}

class _CompletedOrderCard extends StatelessWidget {
  final String orderNumber;
  final String customer;
  final String timeAgo;
  final List<String> items;
  final String total;

  const _CompletedOrderCard({
    required this.orderNumber,
    required this.customer,
    required this.timeAgo,
    required this.items,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.receipt, color: AppColors.evergreen, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Order $orderNumber',
                    style: TextStyle(
                      color: AppColors.evergreen,
                      fontWeight: AppTypography.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.merchantSuccess,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'Completed',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.person, color: AppColors.evergreen.withOpacity(0.6), size: 16),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  customer,
                  style: TextStyle(
                    color: AppColors.evergreen.withOpacity(0.8),
                    fontSize: 12,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.check_circle, color: AppColors.merchantSuccess, size: 16),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  timeAgo,
                  style: TextStyle(
                    color: AppColors.evergreen.withOpacity(0.8),
                    fontSize: 12,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  item,
                  style: TextStyle(
                    color: AppColors.evergreen,
                    fontSize: 14,
                  ),
                ),
              )),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total:',
                style: TextStyle(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.semiBold,
                  fontSize: 14,
                ),
              ),
              Text(
                total,
                style: TextStyle(
                  color: AppColors.turfGreen,
                  fontWeight: AppTypography.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
