import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';

class MenuPage extends ConsumerStatefulWidget {
  const MenuPage({super.key});

  @override
  ConsumerState<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends ConsumerState<MenuPage> {
  String _selectedCategory = 'all';
  bool _isGridView = true;
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> _categories = [
    {'id': 'all', 'label': 'All'},
    {'id': 'appetizers', 'label': 'Appetizers'},
    {'id': 'main', 'label': 'Main'},
    {'id': 'desserts', 'label': 'Desserts'},
    {'id': 'beverages', 'label': 'Beverages'},
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.porcelain,
      body: Column(
        children: [
          _buildCategoryFilters(),
          _buildSearchAndViewToggle(),
          Expanded(
            child: _isGridView ? _buildGridView() : _buildListView(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewMenuItem,
        backgroundColor: AppColors.turfGreen,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildCategoryFilters() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = category['id'] == _selectedCategory;

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _CategoryChip(
                    label: category['label']!,
                    isSelected: isSelected,
                    onTap: () {
                      setState(() {
                        _selectedCategory = category['id']!;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 3,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.turfGreen.withOpacity(0.3),
                  AppColors.lightGold.withOpacity(0.3),
                ],
              ),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndViewToggle() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.porcelain,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search menu...',
                  hintStyle: TextStyle(
                    color: AppColors.evergreen.withOpacity(0.5),
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: AppColors.evergreen.withOpacity(0.5),
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
                onChanged: (value) => setState(() {}),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            decoration: BoxDecoration(
              color: AppColors.turfGreen,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                _ViewToggleButton(
                  icon: Icons.grid_view,
                  isSelected: _isGridView,
                  onTap: () => setState(() => _isGridView = true),
                ),
                _ViewToggleButton(
                  icon: Icons.view_list,
                  isSelected: !_isGridView,
                  onTap: () => setState(() => _isGridView = false),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGridView() {
    final filteredItems = _getFilteredMenuItems();

    if (filteredItems.isEmpty) {
      return const Center(
        child: Text('No menu items found'),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        childAspectRatio: 0.85,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: filteredItems.length,
      itemBuilder: (context, index) {
        return _MenuItemCard(item: filteredItems[index]);
      },
    );
  }

  Widget _buildListView() {
    final filteredItems = _getFilteredMenuItems();

    if (filteredItems.isEmpty) {
      return const Center(
        child: Text('No menu items found'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredItems.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _MenuItemListCard(item: filteredItems[index]),
        );
      },
    );
  }

  List<Map<String, dynamic>> _getFilteredMenuItems() {
    final allItems = [
      {
        'id': '1',
        'name': 'Chicken Inasal',
        'sku': 'GT-001',
        'description': 'Grilled chicken marinated in lemongrass and spices',
        'price': 150,
        'category': 'main',
        'categoryLabel': 'Main Course',
        'isAvailable': true,
        'stock': 45,
        'stockLimit': 50,
        'ordersToday': 12,
        'orderLimit': 50,
        'prepTime': '15-20 mins',
        'spiceLevel': 'Medium',
        'profitMargin': '+47%',
        'sizes': 3,
        'addons': 5,
        'customizable': true,
      },
      {
        'id': '2',
        'name': 'Adobo',
        'sku': 'GT-002',
        'description': 'Classic Filipino braised meat in soy sauce and vinegar',
        'price': 150,
        'category': 'main',
        'categoryLabel': 'Main Course',
        'isAvailable': true,
      },
      {
        'id': '3',
        'name': 'Sisig',
        'sku': 'GT-003',
        'description': 'Sizzling crispy pork with onions and peppers',
        'price': 150,
        'category': 'main',
        'categoryLabel': 'Main Course',
        'isAvailable': true,
      },
      {
        'id': '4',
        'name': 'Lumpia Shanghai',
        'sku': 'GT-004',
        'description': 'Crispy spring rolls filled with seasoned pork',
        'price': 100,
        'category': 'appetizers',
        'categoryLabel': 'Appetizers',
        'isAvailable': true,
      },
      {
        'id': '5',
        'name': 'Fresh Spring Rolls',
        'sku': 'GT-005',
        'description': 'Fresh vegetables wrapped in rice paper',
        'price': 90,
        'category': 'appetizers',
        'categoryLabel': 'Appetizers',
        'isAvailable': false,
      },
    ];

    var filtered = allItems;

    if (_selectedCategory != 'all') {
      filtered = filtered.where((item) => item['category'] == _selectedCategory).toList();
    }

    if (_searchController.text.isNotEmpty) {
      final query = _searchController.text.toLowerCase();
      filtered = filtered.where((item) {
        return item['name'].toString().toLowerCase().contains(query) ||
            item['description'].toString().toLowerCase().contains(query);
      }).toList();
    }

    return filtered;
  }

  void _addNewMenuItem() {
  }

  void _editMenuItem(Map<String, dynamic> item) {
  }

  void _deleteMenuItem(Map<String, dynamic> item) {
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

class _ViewToggleButton extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ViewToggleButton({
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: isSelected ? Colors.white.withOpacity(0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 24,
        ),
      ),
    );
  }
}

class _MenuItemCard extends StatefulWidget {
  final Map<String, dynamic> item;

  const _MenuItemCard({required this.item});

  @override
  State<_MenuItemCard> createState() => _MenuItemCardState();
}

class _MenuItemCardState extends State<_MenuItemCard> {
  late bool isAvailable;

  @override
  void initState() {
    super.initState();
    isAvailable = widget.item['isAvailable'] ?? true;
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final hasStock = item['stock'] != null;
    final stockGood = hasStock && (item['stock'] as int) > 20;
    final stockLow = hasStock && (item['stock'] as int) <= 20 && (item['stock'] as int) > 0;

    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1.5,
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.porcelain,
                        AppColors.porcelain.withOpacity(0.7),
                      ],
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.restaurant,
                      size: 64,
                      color: AppColors.evergreen.withOpacity(0.3),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: isAvailable ? AppColors.merchantSuccess : AppColors.statusOffline,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      isAvailable ? 'AVAILABLE' : 'UNAVAILABLE',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.white,
                            fontWeight: AppTypography.bold,
                            fontSize: 10,
                            letterSpacing: 0.5,
                          ),
                    ),
                  ),
                ),
                if (hasStock)
                  Positioned(
                    bottom: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: stockGood
                            ? AppColors.merchantSuccess
                            : stockLow
                                ? AppColors.amberFlame
                                : AppColors.merchantDanger,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${item['stock']} left',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.white,
                              fontWeight: AppTypography.bold,
                              fontSize: 11,
                            ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item['name'],
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppColors.evergreen,
                                fontWeight: AppTypography.bold,
                              ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (item['sku'] != null)
                        Text(
                          item['sku'],
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.evergreen.withOpacity(0.5),
                                fontSize: 10,
                              ),
                        ),
                    ],
                  ),
                  Text(
                    item['categoryLabel'] ?? '',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.evergreen.withOpacity(0.6),
                          fontSize: 11,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item['description'],
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.evergreen.withOpacity(0.7),
                          fontSize: 11,
                        ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '₱${item['price']}',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: AppColors.turfGreen,
                                fontWeight: AppTypography.bold,
                              ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.edit, size: 18),
                        color: AppColors.evergreen.withOpacity(0.6),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.delete, size: 18),
                        color: AppColors.evergreen.withOpacity(0.6),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      const SizedBox(width: 8),
                      Transform.scale(
                        scale: 0.75,
                        child: Switch(
                          value: isAvailable,
                          onChanged: (value) {
                            setState(() {
                              isAvailable = value;
                            });
                          },
                          activeColor: AppColors.turfGreen,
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
    );
  }
}

class _MenuItemListCard extends StatefulWidget {
  final Map<String, dynamic> item;

  const _MenuItemListCard({required this.item});

  @override
  State<_MenuItemListCard> createState() => _MenuItemListCardState();
}

class _MenuItemListCardState extends State<_MenuItemListCard> {
  late bool isAvailable;

  @override
  void initState() {
    super.initState();
    isAvailable = widget.item['isAvailable'] ?? true;
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final hasStock = item['stock'] != null;

    return Container(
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
      child: Row(
        children: [
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.porcelain,
                  AppColors.porcelain.withOpacity(0.7),
                ],
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Icon(
                    Icons.restaurant,
                    size: 48,
                    color: AppColors.evergreen.withOpacity(0.3),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: isAvailable ? AppColors.merchantSuccess : AppColors.statusOffline,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      isAvailable ? 'AVAILABLE' : 'UNAVAILABLE',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.white,
                            fontWeight: AppTypography.bold,
                            fontSize: 9,
                            letterSpacing: 0.5,
                          ),
                    ),
                  ),
                ),
                if (hasStock)
                  Positioned(
                    bottom: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.merchantSuccess,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '${item['stock']} left',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.white,
                              fontWeight: AppTypography.bold,
                              fontSize: 10,
                            ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item['name'],
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: AppColors.evergreen,
                                fontWeight: AppTypography.bold,
                              ),
                        ),
                      ),
                      if (item['sku'] != null)
                        Text(
                          item['sku'],
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.evergreen.withOpacity(0.5),
                              ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item['categoryLabel'] ?? '',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.evergreen.withOpacity(0.6),
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item['description'],
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.evergreen.withOpacity(0.7),
                        ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (item['prepTime'] != null || item['spiceLevel'] != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          if (item['prepTime'] != null)
                            _MetaChip(
                              icon: Icons.schedule,
                              label: item['prepTime'],
                            ),
                          if (item['spiceLevel'] != null) _SpiceBadge(level: item['spiceLevel']),
                          if (item['orderLimit'] != null)
                            _MetaChip(
                              label: '${item['ordersToday']}/${item['orderLimit']} orders today',
                              color: AppColors.evergreen.withOpacity(0.1),
                            ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Text(
                              '₱${item['price']}',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppColors.turfGreen,
                                    fontWeight: AppTypography.bold,
                                  ),
                            ),
                            if (item['profitMargin'] != null) ...[
                              const SizedBox(width: 6),
                              Text(
                                item['profitMargin'],
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppColors.merchantSuccess,
                                      fontWeight: AppTypography.semiBold,
                                    ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.edit, size: 20),
                        color: AppColors.evergreen.withOpacity(0.6),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.delete, size: 20),
                        color: AppColors.evergreen.withOpacity(0.6),
                      ),
                      Transform.scale(
                        scale: 0.8,
                        child: Switch(
                          value: isAvailable,
                          onChanged: (value) {
                            setState(() {
                              isAvailable = value;
                            });
                          },
                          activeColor: AppColors.turfGreen,
                        ),
                      ),
                    ],
                  ),
                  if (item['sizes'] != null || item['addons'] != null || item['customizable'] == true)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          if (item['sizes'] != null) _ExtraTag(label: '${item['sizes']} sizes available'),
                          if (item['addons'] != null) _ExtraTag(label: '${item['addons']} add-ons'),
                          if (item['customizable'] == true) _ExtraTag(label: 'Customizable'),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  final IconData? icon;
  final String label;
  final Color? color;

  const _MetaChip({
    this.icon,
    required this.label,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color ?? AppColors.porcelain,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 12,
              color: AppColors.evergreen.withOpacity(0.7),
            ),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.evergreen.withOpacity(0.7),
                  fontSize: 11,
                ),
          ),
        ],
      ),
    );
  }
}

class _SpiceBadge extends StatelessWidget {
  final String level;

  const _SpiceBadge({required this.level});

  Color _getColor() {
    switch (level.toLowerCase()) {
      case 'mild':
        return AppColors.lightGold;
      case 'medium':
        return AppColors.amberFlame;
      case 'hot':
        return AppColors.merchantDanger;
      default:
        return AppColors.evergreen;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _getColor().withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        level,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: _getColor(),
              fontWeight: AppTypography.semiBold,
              fontSize: 11,
            ),
      ),
    );
  }
}

class _ExtraTag extends StatelessWidget {
  final String label;

  const _ExtraTag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.turfGreen.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: AppColors.turfGreen.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.turfGreen,
              fontSize: 10,
              fontWeight: AppTypography.medium,
            ),
      ),
    );
  }
}
