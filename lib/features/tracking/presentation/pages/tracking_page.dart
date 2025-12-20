import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/common_widgets.dart';

class TrackingPage extends ConsumerStatefulWidget {
  const TrackingPage({super.key});

  @override
  ConsumerState<TrackingPage> createState() => _TrackingPageState();
}

class _TrackingPageState extends ConsumerState<TrackingPage> {
  String _selectedFilter = 'All';
  
  final List<String> _filters = ['All', 'Preparing', 'Out for Delivery', 'Delivered'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.porcelain,
      appBar: AppBar(
        title: Text(
          'Delivery Tracking',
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
            icon: Icon(Icons.refresh, color: AppColors.turfGreen),
            onPressed: _refreshDeliveries,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Map View
            _buildMapView(),
            
            // Filter Tabs
            _buildFilterTabs(),
            
            // Delivery List
            Expanded(
              child: _buildDeliveryList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMapView() {
    return Container(
      height: 250,
      width: double.infinity,
      margin: const EdgeInsets.all(AppDimensions.containerPadding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowMedium,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
        child: Stack(
          children: [
            // Map Image
            Image.asset(
              'assets/images/map-tracking.png',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: AppColors.surfaceSecondary,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.map,
                        size: 60,
                        color: AppColors.statusOffline,
                      ),
                      const SizedBox(height: AppDimensions.elementSpacing),
                      Text(
                        'Map View',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.statusOffline,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            
            // Map Overlay Controls
            Positioned(
              top: AppDimensions.componentSpacing,
              right: AppDimensions.componentSpacing,
              child: Column(
                children: [
                  _buildMapControl(Icons.my_location, 'Center on Restaurant'),
                  const SizedBox(height: AppDimensions.elementSpacing),
                  _buildMapControl(Icons.layers, 'Toggle Traffic'),
                ],
              ),
            ),
            
            // Active Deliveries Counter
            Positioned(
              bottom: AppDimensions.componentSpacing,
              left: AppDimensions.componentSpacing,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.componentSpacing,
                  vertical: AppDimensions.elementSpacing,
                ),
                decoration: BoxDecoration(
                  color: AppColors.turfGreen,
                  borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.shadowMedium,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.delivery_dining,
                      color: Colors.white,
                      size: 20,
                    ),
                    const SizedBox(width: AppDimensions.elementSpacing / 2),
                    Text(
                      '5 Active Deliveries',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: AppTypography.semiBold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMapControl(IconData icon, String tooltip) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius / 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowMedium,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppDimensions.cardRadius / 2),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(tooltip),
                duration: const Duration(seconds: 1),
              ),
            );
          },
          child: Icon(
            icon,
            color: AppColors.turfGreen,
            size: 20,
          ),
        ),
      ),
    );
  }

  Widget _buildFilterTabs() {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.containerPadding),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        itemBuilder: (context, index) {
          final filter = _filters[index];
          final isSelected = filter == _selectedFilter;
          
          return Padding(
            padding: const EdgeInsets.only(right: AppDimensions.elementSpacing),
            child: FilterChip(
              label: Text(filter),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedFilter = filter;
                });
              },
              selectedColor: AppColors.turfGreen.withOpacity(0.2),
              labelStyle: TextStyle(
                color: isSelected ? AppColors.turfGreen : AppColors.statusOffline,
                fontWeight: isSelected ? AppTypography.semiBold : AppTypography.regular,
              ),
              side: BorderSide(
                color: isSelected ? AppColors.turfGreen : AppColors.statusOffline.withOpacity(0.3),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDeliveryList() {
    final filteredDeliveries = _getFilteredDeliveries();
    
    if (filteredDeliveries.isEmpty) {
      return Center(
        child: EmptyStateWidget(
          icon: Icons.delivery_dining,
          title: 'No ${_selectedFilter == 'All' ? '' : _selectedFilter} Deliveries',
          subtitle: 'Delivery orders will appear here',
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.containerPadding),
      itemCount: filteredDeliveries.length,
      itemBuilder: (context, index) {
        final delivery = filteredDeliveries[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppDimensions.componentSpacing),
          child: _buildDeliveryCard(delivery),
        );
      },
    );
  }

  Widget _buildDeliveryCard(Map<String, dynamic> delivery) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Delivery Header
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: _getStatusColor(delivery['status']),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: AppDimensions.elementSpacing),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order #${delivery['orderId']}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.evergreen,
                        fontWeight: AppTypography.semiBold,
                      ),
                    ),
                    Text(
                      delivery['customerName'],
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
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
                    delivery['estimatedTime'],
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.turfGreen,
                      fontWeight: AppTypography.semiBold,
                    ),
                  ),
                  Text(
                    delivery['status'],
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: _getStatusColor(delivery['status']),
                      fontWeight: AppTypography.semiBold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.componentSpacing),
          
          // Address
          Row(
            children: [
              Icon(
                Icons.location_on,
                color: AppColors.merchantInfo,
                size: 16,
              ),
              const SizedBox(width: AppDimensions.elementSpacing / 2),
              Expanded(
                child: Text(
                  delivery['address'],
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.evergreen,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.elementSpacing),
          
          // Driver Info
          if (delivery['driverName'] != null) ...[
            Row(
              children: [
                Icon(
                  Icons.person,
                  color: AppColors.merchantInfo,
                  size: 16,
                ),
                const SizedBox(width: AppDimensions.elementSpacing / 2),
                Text(
                  'Driver: ${delivery['driverName']}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.evergreen,
                  ),
                ),
                const Spacer(),
                AppButton(
                  text: 'Contact',
                  onPressed: () => _contactDriver(delivery),
                  type: ButtonType.text,
                  icon: Icons.phone,
                ),
              ],
            ),
          ],
          
          const SizedBox(height: AppDimensions.componentSpacing),
          
          // Action Buttons
          _buildDeliveryActions(delivery),
        ],
      ),
    );
  }

  Widget _buildDeliveryActions(Map<String, dynamic> delivery) {
    switch (delivery['status']) {
      case 'Preparing':
        return AppButton(
          text: 'Mark Ready for Pickup',
          onPressed: () => _updateDeliveryStatus(delivery['orderId'], 'Ready for Pickup'),
          width: double.infinity,
          icon: Icons.check,
        );
      case 'Out for Delivery':
        return Row(
          children: [
            Expanded(
              child: AppButton(
                text: 'Track on Map',
                onPressed: () => _trackOnMap(delivery),
                type: ButtonType.secondary,
                icon: Icons.map,
              ),
            ),
            const SizedBox(width: AppDimensions.elementSpacing),
            Expanded(
              child: AppButton(
                text: 'Update ETA',
                onPressed: () => _updateETA(delivery),
                type: ButtonType.text,
                icon: Icons.schedule,
              ),
            ),
          ],
        );
      default:
        return AppButton(
          text: 'View Details',
          onPressed: () => _viewDeliveryDetails(delivery),
          type: ButtonType.text,
          width: double.infinity,
          icon: Icons.visibility,
        );
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Preparing':
        return AppColors.merchantWarning;
      case 'Ready for Pickup':
        return AppColors.merchantInfo;
      case 'Out for Delivery':
        return AppColors.statusActive;
      case 'Delivered':
        return AppColors.merchantSuccess;
      default:
        return AppColors.statusOffline;
    }
  }

  List<Map<String, dynamic>> _getFilteredDeliveries() {
    // Mock data - replace with actual data source
    final allDeliveries = [
      {
        'orderId': '1234',
        'customerName': 'John Doe',
        'address': '123 Main St, Downtown',
        'status': 'Preparing',
        'estimatedTime': '15 min',
        'driverName': null,
      },
      {
        'orderId': '1235',
        'customerName': 'Jane Smith',
        'address': '456 Oak Ave, Midtown',
        'status': 'Out for Delivery',
        'estimatedTime': '8 min',
        'driverName': 'Mike Johnson',
      },
      {
        'orderId': '1236',
        'customerName': 'Bob Wilson',
        'address': '789 Pine Rd, Uptown',
        'status': 'Ready for Pickup',
        'estimatedTime': '5 min',
        'driverName': 'Sarah Davis',
      },
      {
        'orderId': '1237',
        'customerName': 'Alice Brown',
        'address': '321 Elm St, Westside',
        'status': 'Delivered',
        'estimatedTime': 'Completed',
        'driverName': 'Tom Anderson',
      },
    ];

    if (_selectedFilter == 'All') {
      return allDeliveries;
    }
    
    return allDeliveries.where((delivery) => delivery['status'] == _selectedFilter).toList();
  }

  void _refreshDeliveries() {
    // TODO: Implement delivery refresh
  }

  void _updateDeliveryStatus(String orderId, String newStatus) {
    // TODO: Implement delivery status update
  }

  void _contactDriver(Map<String, dynamic> delivery) {
    // TODO: Implement driver contact functionality
  }

  void _trackOnMap(Map<String, dynamic> delivery) {
    // TODO: Implement map tracking
  }

  void _updateETA(Map<String, dynamic> delivery) {
    // TODO: Implement ETA update
  }

  void _viewDeliveryDetails(Map<String, dynamic> delivery) {
    // TODO: Navigate to delivery details page
  }
}