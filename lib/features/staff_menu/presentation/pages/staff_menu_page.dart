import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';

class StaffMenuPage extends ConsumerStatefulWidget {
  const StaffMenuPage({super.key});

  @override
  ConsumerState<StaffMenuPage> createState() => _StaffMenuPageState();
}

class _StaffMenuPageState extends ConsumerState<StaffMenuPage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'all';
  String _sortBy = 'default';
  bool _isGridView = true;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  final List<Map<String, dynamic>> _menuItems = [
    {
      'name': 'Lumpia Shanghai',
      'category': 'appetizers',
      'description': 'Crispy Filipino spring rolls filled with savory meat and vegetables',
      'price': 100,
      'prepTime': 15,
      'available': true,
      'stock': 'high',
      'image': 'assets/images/lumpia.jpg',
    },
    {
      'name': 'Fresh Spring Rolls',
      'category': 'appetizers',
      'description': 'Light and healthy spring rolls with fresh vegetables',
      'price': 90,
      'prepTime': 12,
      'available': true,
      'stock': 'low',
      'image': 'assets/images/spring-rolls.jpg',
    },
    {
      'name': 'Chicken Inasal',
      'category': 'main',
      'description': 'Grilled chicken marinated in Filipino spices',
      'price': 150,
      'prepTime': 25,
      'available': true,
      'stock': 'high',
      'image': 'assets/images/chicken-inasal.jpg',
    },
    {
      'name': 'Adobo',
      'category': 'main',
      'description': 'Classic Filipino chicken or pork stew in soy sauce and vinegar',
      'price': 150,
      'prepTime': 30,
      'available': true,
      'stock': 'high',
      'image': 'assets/images/adobo.jpg',
    },
    {
      'name': 'Sisig',
      'category': 'main',
      'description': 'Sizzling pork with onions and chili peppers',
      'price': 150,
      'prepTime': 20,
      'available': true,
      'stock': 'low',
      'image': 'assets/images/sisig.jpg',
    },
    {
      'name': 'Pancit Canton',
      'category': 'main',
      'description': 'Stir-fried noodles with vegetables and meat',
      'price': 120,
      'prepTime': 18,
      'available': true,
      'stock': 'high',
      'image': 'assets/images/pancit.jpg',
    },
    {
      'name': 'Beef Tapa',
      'category': 'main',
      'description': 'Marinated beef served with garlic rice and eggs',
      'price': 180,
      'prepTime': 22,
      'available': false,
      'stock': 'out',
      'image': 'assets/images/beef-tapa.jpg',
    },
    {
      'name': 'Halo-Halo',
      'category': 'desserts',
      'description': 'Classic Filipino shaved ice dessert with sweet beans and fruits',
      'price': 100,
      'prepTime': 10,
      'available': true,
      'stock': 'high',
      'image': 'assets/images/halo-halo.jpg',
    },
    {
      'name': 'Leche Flan',
      'category': 'desserts',
      'description': 'Creamy Filipino caramel custard',
      'price': 80,
      'prepTime': 8,
      'available': true,
      'stock': 'high',
      'image': 'assets/images/leche-flan.jpg',
    },
    {
      'name': 'Buko Juice',
      'category': 'beverages',
      'description': 'Fresh coconut juice served cold',
      'price': 60,
      'prepTime': 5,
      'available': true,
      'stock': 'high',
      'image': 'assets/images/buko-juice.jpg',
    },
    {
      'name': 'Calamansi Juice',
      'category': 'beverages',
      'description': 'Refreshing Filipino lime juice',
      'price': 50,
      'prepTime': 5,
      'available': true,
      'stock': 'high',
      'image': 'assets/images/calamansi.jpg',
    },
    {
      'name': 'Iced Coffee',
      'category': 'beverages',
      'description': 'Cold brewed coffee with milk and sugar',
      'price': 70,
      'prepTime': 5,
      'available': true,
      'stock': 'high',
      'image': 'assets/images/iced-coffee.jpg',
    },
  ];

  List<Map<String, dynamic>> get _filteredItems {
    var items = _menuItems.where((item) {
      if (_selectedCategory != 'all' && item['category'] != _selectedCategory) {
        return false;
      }
      if (_searchController.text.isNotEmpty &&
          !item['name'].toLowerCase().contains(_searchController.text.toLowerCase())) {
        return false;
      }
      return true;
    }).toList();

    // Sort items
    switch (_sortBy) {
      case 'name-asc':
        items.sort((a, b) => a['name'].compareTo(b['name']));
        break;
      case 'name-desc':
        items.sort((a, b) => b['name'].compareTo(a['name']));
        break;
      case 'price-asc':
        items.sort((a, b) => a['price'].compareTo(b['price']));
        break;
      case 'price-desc':
        items.sort((a, b) => b['price'].compareTo(a['price']));
        break;
      case 'prep-time':
        items.sort((a, b) => a['prepTime'].compareTo(b['prepTime']));
        break;
    }

    return items;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.porcelain,
      floatingActionButton: FloatingActionButton(
        mini: true,
        backgroundColor: AppColors.turfGreen,
        onPressed: () {
          setState(() {
            _isGridView = !_isGridView;
          });
        },
        child: Icon(
          _isGridView ? Icons.view_list : Icons.grid_view,
          color: Colors.white,
        ),
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildCategoryFilters(),
          _buildSortDropdown(),
          Expanded(
            child: _isGridView ? _buildGridView() : _buildListView(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search menu items...',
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

  Widget _buildCategoryFilters() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _CategoryChip(
              label: 'All',
              isSelected: _selectedCategory == 'all',
              onTap: () => setState(() => _selectedCategory = 'all'),
            ),
            const SizedBox(width: 8),
            _CategoryChip(
              label: 'Appetizers',
              isSelected: _selectedCategory == 'appetizers',
              onTap: () => setState(() => _selectedCategory = 'appetizers'),
            ),
            const SizedBox(width: 8),
            _CategoryChip(
              label: 'Main Course',
              isSelected: _selectedCategory == 'main',
              onTap: () => setState(() => _selectedCategory = 'main'),
            ),
            const SizedBox(width: 8),
            _CategoryChip(
              label: 'Desserts',
              isSelected: _selectedCategory == 'desserts',
              onTap: () => setState(() => _selectedCategory = 'desserts'),
            ),
            const SizedBox(width: 8),
            _CategoryChip(
              label: 'Beverages',
              isSelected: _selectedCategory == 'beverages',
              onTap: () => setState(() => _selectedCategory = 'beverages'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSortDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(Icons.sort, color: AppColors.evergreen.withOpacity(0.6), size: 20),
          const SizedBox(width: 8),
          Text(
            'Sort by:',
            style: TextStyle(
              color: AppColors.evergreen.withOpacity(0.8),
              fontWeight: AppTypography.medium,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.evergreen.withOpacity(0.2)),
              ),
              child: DropdownButton<String>(
                value: _sortBy,
                isExpanded: true,
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(value: 'default', child: Text('Default')),
                  DropdownMenuItem(value: 'name-asc', child: Text('Name (A-Z)')),
                  DropdownMenuItem(value: 'name-desc', child: Text('Name (Z-A)')),
                  DropdownMenuItem(value: 'price-asc', child: Text('Price (Low to High)')),
                  DropdownMenuItem(value: 'price-desc', child: Text('Price (High to Low)')),
                  DropdownMenuItem(value: 'prep-time', child: Text('Prep Time (Fastest First)')),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _sortBy = value);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGridView() {
    final items = _filteredItems;
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) => _MenuCard(item: items[index]),
    );
  }

  Widget _buildListView() {
    final items = _filteredItems;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: _MenuListItem(item: items[index]),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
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
            color: isSelected ? AppColors.turfGreen : AppColors.evergreen.withOpacity(0.3),
          ),
        ),
        child: Text(
          label,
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

class _MenuCard extends StatelessWidget {
  final Map<String, dynamic> item;

  const _MenuCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final isAvailable = item['available'] as bool;
    final stock = item['stock'] as String;

    return GestureDetector(
      onTap: () => _showDetailsDialog(context),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 120,
                  decoration: BoxDecoration(
                    color: AppColors.porcelain,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.restaurant,
                      size: 48,
                      color: AppColors.evergreen.withOpacity(0.3),
                    ),
                  ),
                ),
                Positioned(
                  top: 6,
                  right: 6,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      color: isAvailable ? AppColors.merchantSuccess : AppColors.merchantDanger,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      isAvailable ? 'AVAILABLE' : 'UNAVAILABLE',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 6,
                  left: 6,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      color: stock == 'high'
                          ? AppColors.merchantSuccess
                          : stock == 'low'
                              ? AppColors.amberFlame
                              : AppColors.merchantDanger,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      stock == 'high'
                          ? 'IN STOCK'
                          : stock == 'low'
                              ? 'LOW STOCK'
                              : 'OUT OF STOCK',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            item['name'],
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppColors.evergreen,
                                  fontWeight: AppTypography.bold,
                                  fontSize: 11,
                                ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 1),
                          Text(
                            item['description'],
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.evergreen.withOpacity(0.7),
                                  fontSize: 8,
                                ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.schedule, size: 10, color: AppColors.evergreen.withOpacity(0.6)),
                            const SizedBox(width: 2),
                            Text(
                              '${item['prepTime']} min',
                              style: TextStyle(
                                color: AppColors.evergreen.withOpacity(0.6),
                                fontSize: 8,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 1),
                        Text(
                          '₱${item['price']}',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                color: AppColors.turfGreen,
                                fontWeight: AppTypography.bold,
                                fontSize: 13,
                              ),
                        ),
                      ],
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

  void _showDetailsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(item['name']),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Description:', style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(item['description']),
              const SizedBox(height: 12),
              Text('Price: ₱${item['price']}'),
              Text('Prep Time: ${item['prepTime']} min'),
              Text('Status: ${item['available'] ? 'Available' : 'Unavailable'}'),
              Text('Stock: ${item['stock']}'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _MenuListItem extends StatelessWidget {
  final Map<String, dynamic> item;

  const _MenuListItem({required this.item});

  @override
  Widget build(BuildContext context) {
    final isAvailable = item['available'] as bool;
    final stock = item['stock'] as String;

    return Container(
      padding: const EdgeInsets.all(12),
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
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.porcelain,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.restaurant,
              size: 32,
              color: AppColors.evergreen.withOpacity(0.3),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'],
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.evergreen,
                        fontWeight: AppTypography.bold,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  item['description'],
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.evergreen.withOpacity(0.7),
                      ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: isAvailable
                            ? AppColors.merchantSuccess.withOpacity(0.15)
                            : AppColors.merchantDanger.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        isAvailable ? 'Available' : 'Unavailable',
                        style: TextStyle(
                          color: isAvailable ? AppColors.merchantSuccess : AppColors.merchantDanger,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(Icons.schedule, size: 14, color: AppColors.evergreen.withOpacity(0.6)),
                    const SizedBox(width: 4),
                    Text(
                      '${item['prepTime']} min',
                      style: TextStyle(
                        color: AppColors.evergreen.withOpacity(0.6),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Text(
            '₱${item['price']}',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.turfGreen,
                  fontWeight: AppTypography.bold,
                ),
          ),
        ],
      ),
    );
  }
}
