import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/common_widgets.dart';

class MenuPage extends ConsumerStatefulWidget {
  const MenuPage({super.key});

  @override
  ConsumerState<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends ConsumerState<MenuPage> {
  String _selectedCategory = 'All';
  
  final List<String> _categories = [
    'All',
    'Appetizers',
    'Main Dishes',
    'Soups',
    'Desserts',
    'Beverages',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.porcelain,
      appBar: AppBar(
        title: Text(
          'Menu Management',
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
            icon: Icon(Icons.add, color: AppColors.turfGreen),
            onPressed: _addNewMenuItem,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Category Filter
            _buildCategoryFilter(),
            
            // Menu Items List
            Expanded(
              child: _buildMenuItemsList(),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewMenuItem,
        backgroundColor: AppColors.turfGreen,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.elementSpacing),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.containerPadding),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = category == _selectedCategory;
          
          return Padding(
            padding: const EdgeInsets.only(right: AppDimensions.elementSpacing),
            child: FilterChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedCategory = category;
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

  Widget _buildMenuItemsList() {
    final filteredItems = _getFilteredMenuItems();
    
    if (filteredItems.isEmpty) {
      return Center(
        child: EmptyStateWidget(
          icon: Icons.restaurant_menu,
          title: 'No Menu Items',
          subtitle: 'Add your first menu item to get started',
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.containerPadding),
      itemCount: filteredItems.length,
      itemBuilder: (context, index) {
        final item = filteredItems[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppDimensions.componentSpacing),
          child: _buildMenuItemCard(item),
        );
      },
    );
  }

  Widget _buildMenuItemCard(Map<String, dynamic> item) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Food Image Placeholder
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.surfaceSecondary,
                  borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
                ),
                child: Icon(
                  Icons.fastfood,
                  color: AppColors.statusOffline,
                  size: AppDimensions.iconLg,
                ),
              ),
              
              const SizedBox(width: AppDimensions.componentSpacing),
              
              // Item Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item['name'],
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: AppColors.evergreen,
                              fontWeight: AppTypography.semiBold,
                            ),
                          ),
                        ),
                        _buildAvailabilityToggle(item),
                      ],
                    ),
                    
                    const SizedBox(height: AppDimensions.elementSpacing / 2),
                    
                    Text(
                      item['description'],
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.statusOffline,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    const SizedBox(height: AppDimensions.elementSpacing),
                    
                    Row(
                      children: [
                        Text(
                          '${item['price']}',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.turfGreen,
                            fontWeight: AppTypography.bold,
                          ),
                        ),
                        const SizedBox(width: AppDimensions.componentSpacing),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.elementSpacing,
                            vertical: AppDimensions.elementSpacing / 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.merchantInfo.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(AppDimensions.cardRadius / 2),
                          ),
                          child: Text(
                            item['category'],
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.merchantInfo,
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
          
          const SizedBox(height: AppDimensions.componentSpacing),
          
          // Action Buttons
          Row(
            children: [
              Expanded(
                child: AppButton(
                  text: 'Edit',
                  onPressed: () => _editMenuItem(item),
                  type: ButtonType.secondary,
                  icon: Icons.edit,
                ),
              ),
              const SizedBox(width: AppDimensions.elementSpacing),
              Expanded(
                child: AppButton(
                  text: 'Duplicate',
                  onPressed: () => _duplicateMenuItem(item),
                  type: ButtonType.text,
                  icon: Icons.copy,
                ),
              ),
              const SizedBox(width: AppDimensions.elementSpacing),
              AppButton(
                text: '',
                onPressed: () => _deleteMenuItem(item),
                type: ButtonType.text,
                icon: Icons.delete,
                width: 48,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAvailabilityToggle(Map<String, dynamic> item) {
    return Switch(
      value: item['isAvailable'],
      onChanged: (value) => _toggleItemAvailability(item, value),
      activeColor: AppColors.merchantSuccess,
      inactiveThumbColor: AppColors.statusOffline,
    );
  }

  List<Map<String, dynamic>> _getFilteredMenuItems() {
    // Mock data - replace with actual data source
    final allItems = [
      {
        'id': '1',
        'name': 'Pad Thai',
        'description': 'Classic Thai stir-fried noodles with tamarind sauce, tofu, and vegetables',
        'price': '₱15.50',
        'category': 'Main Dishes',
        'isAvailable': true,
      },
      {
        'id': '2',
        'name': 'Tom Yum Soup',
        'description': 'Spicy and sour soup with mushrooms, tomatoes, and aromatic herbs',
        'price': '₱8.00',
        'category': 'Soups',
        'isAvailable': true,
      },
      {
        'id': '3',
        'name': 'Spring Rolls',
        'description': 'Fresh vegetables wrapped in rice paper, served with peanut sauce',
        'price': '₱6.75',
        'category': 'Appetizers',
        'isAvailable': false,
      },
      {
        'id': '4',
        'name': 'Green Curry',
        'description': 'Creamy coconut curry with Thai basil and bamboo shoots',
        'price': '₱16.50',
        'category': 'Main Dishes',
        'isAvailable': true,
      },
      {
        'id': '5',
        'name': 'Mango Sticky Rice',
        'description': 'Traditional Thai dessert with sweet coconut milk',
        'price': '₱7.00',
        'category': 'Desserts',
        'isAvailable': true,
      },
      {
        'id': '6',
        'name': 'Thai Iced Tea',
        'description': 'Sweet and creamy traditional Thai tea',
        'price': '₱5.00',
        'category': 'Beverages',
        'isAvailable': true,
      },
    ];

    if (_selectedCategory == 'All') {
      return allItems;
    }
    
    return allItems.where((item) => item['category'] == _selectedCategory).toList();
  }

  void _addNewMenuItem() {
    // TODO: Navigate to add menu item page
  }

  void _editMenuItem(Map<String, dynamic> item) {
    // TODO: Navigate to edit menu item page
  }

  void _duplicateMenuItem(Map<String, dynamic> item) {
    // TODO: Implement item duplication
  }

  void _deleteMenuItem(Map<String, dynamic> item) {
    // TODO: Implement item deletion with confirmation
  }

  void _toggleItemAvailability(Map<String, dynamic> item, bool isAvailable) {
    // TODO: Update item availability in database
    setState(() {
      item['isAvailable'] = isAvailable;
    });
    
    // Availability updated silently
  }
}