import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/common_widgets.dart';

class OrdersPage extends ConsumerStatefulWidget {
  const OrdersPage({super.key});

  @override
  ConsumerState<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends ConsumerState<OrdersPage>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.porcelain,
      appBar: AppBar(
        title: Text(
          'Orders Management',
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
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.turfGreen,
          unselectedLabelColor: AppColors.statusOffline,
          indicatorColor: AppColors.turfGreen,
          tabs: const [
            Tab(text: 'New'),
            Tab(text: 'Preparing'),
            Tab(text: 'Ready'),
            Tab(text: 'Completed'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildOrdersList('new'),
          _buildOrdersList('preparing'),
          _buildOrdersList('ready'),
          _buildOrdersList('completed'),
        ],
      ),
    );
  }

  Widget _buildOrdersList(String status) {
    final orders = _getOrdersByStatus(status);
    
    if (orders.isEmpty) {
      return Center(
        child: EmptyStateWidget(
          icon: Icons.receipt_long,
          title: 'No ${status.toUpperCase()} Orders',
          subtitle: 'Orders will appear here when they match this status',
        ),
      );
    }

    return SafeArea(
      child: ListView.builder(
        padding: const EdgeInsets.all(AppDimensions.containerPadding),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: AppDimensions.componentSpacing),
            child: _buildOrderCard(order),
          );
        },
      ),
    );
  }

  Widget _buildOrderCard(Map<String, dynamic> order) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Order Header
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order #${order['id']}',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.evergreen,
                        fontWeight: AppTypography.semiBold,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.elementSpacing / 2),
                    Text(
                      order['customerName'],
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.statusOffline,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${order['total']}',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.turfGreen,
                      fontWeight: AppTypography.bold,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.elementSpacing / 2),
                  Text(
                    order['time'],
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.statusOffline,
                    ),
                  ),
                ],
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.componentSpacing),
          
          // Order Items
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Items:',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.evergreen,
                  fontWeight: AppTypography.semiBold,
                ),
              ),
              const SizedBox(height: AppDimensions.elementSpacing),
              ...order['items'].map<Widget>((item) => Padding(
                padding: const EdgeInsets.only(bottom: AppDimensions.elementSpacing / 2),
                child: Row(
                  children: [
                    Text(
                      '${item['quantity']}x ',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.turfGreen,
                        fontWeight: AppTypography.semiBold,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        item['name'],
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.evergreen,
                        ),
                      ),
                    ),
                    Text(
                      '${item['price']}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.statusOffline,
                      ),
                    ),
                  ],
                ),
              )).toList(),
            ],
          ),
          
          const SizedBox(height: AppDimensions.componentSpacing),
          
          // Action Buttons
          _buildOrderActions(order),
        ],
      ),
    );
  }

  Widget _buildOrderActions(Map<String, dynamic> order) {
    switch (order['status']) {
      case 'new':
        return Row(
          children: [
            Expanded(
              child: AppButton(
                text: 'Accept',
                onPressed: () => _updateOrderStatus(order['id'], 'preparing'),
                icon: Icons.check,
              ),
            ),
            const SizedBox(width: AppDimensions.elementSpacing),
            Expanded(
              child: AppButton(
                text: 'Reject',
                onPressed: () => _rejectOrder(order['id']),
                type: ButtonType.secondary,
                icon: Icons.close,
              ),
            ),
          ],
        );
      case 'preparing':
        return AppButton(
          text: 'Mark Ready',
          onPressed: () => _updateOrderStatus(order['id'], 'ready'),
          width: double.infinity,
          icon: Icons.restaurant,
        );
      case 'ready':
        return AppButton(
          text: 'Mark Completed',
          onPressed: () => _updateOrderStatus(order['id'], 'completed'),
          width: double.infinity,
          icon: Icons.done_all,
        );
      default:
        return AppButton(
          text: 'View Details',
          onPressed: () => _viewOrderDetails(order['id']),
          type: ButtonType.text,
          width: double.infinity,
          icon: Icons.visibility,
        );
    }
  }

  List<Map<String, dynamic>> _getOrdersByStatus(String status) {
    // Mock data - replace with actual data source
    final allOrders = [
      {
        'id': '1234',
        'customerName': 'John Doe',
        'total': '₱28.50',
        'time': '2:30 PM',
        'status': 'new',
        'items': [
          {'name': 'Pad Thai', 'quantity': 1, 'price': '₱15.50'},
          {'name': 'Tom Yum Soup', 'quantity': 1, 'price': '₱8.00'},
          {'name': 'Thai Iced Tea', 'quantity': 1, 'price': '₱5.00'},
        ],
      },
      {
        'id': '1235',
        'customerName': 'Jane Smith',
        'total': '₱42.75',
        'time': '2:15 PM',
        'status': 'preparing',
        'items': [
          {'name': 'Green Curry', 'quantity': 2, 'price': '₱16.50'},
          {'name': 'Spring Rolls', 'quantity': 1, 'price': '₱6.75'},
          {'name': 'Mango Sticky Rice', 'quantity': 1, 'price': '₱3.00'},
        ],
      },
      {
        'id': '1236',
        'customerName': 'Mike Johnson',
        'total': '₱19.25',
        'time': '2:00 PM',
        'status': 'ready',
        'items': [
          {'name': 'Fried Rice', 'quantity': 1, 'price': '₱12.25'},
          {'name': 'Thai Iced Coffee', 'quantity': 1, 'price': '₱7.00'},
        ],
      },
      {
        'id': '1237',
        'customerName': 'Sarah Wilson',
        'total': '₱35.60',
        'time': '1:45 PM',
        'status': 'completed',
        'items': [
          {'name': 'Massaman Curry', 'quantity': 1, 'price': '₱18.00'},
          {'name': 'Papaya Salad', 'quantity': 1, 'price': '₱9.60'},
          {'name': 'Coconut Water', 'quantity': 1, 'price': '₱8.00'},
        ],
      },
    ];

    return allOrders.where((order) => order['status'] == status).toList();
  }

  void _updateOrderStatus(String orderId, String newStatus) {
    // TODO: Implement order status update
  }

  void _rejectOrder(String orderId) {
    // TODO: Implement order rejection
  }

  void _viewOrderDetails(String orderId) {
    // TODO: Navigate to order details page
  }
}