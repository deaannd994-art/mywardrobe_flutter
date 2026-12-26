import 'package:flutter/material.dart';
import '../models/clothing_item.dart';
import '../state/wardrobe_state.dart';
import '../theme/app_theme.dart';
import '../widgets/wardrobe_widgets.dart';
import 'add_edit_clothing_screen.dart';
import 'clothing_detail_screen.dart';
import 'favorites_screen.dart';

class WardrobeScreen extends StatefulWidget {
  final WardrobeState state;
  const WardrobeScreen({super.key, required this.state});

  @override
  State<WardrobeScreen> createState() => _WardrobeScreenState();
}

class _WardrobeScreenState extends State<WardrobeScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  ClothingCategory? _selectedCategory; // null = All
  String _searchQuery = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ext = WardrobeThemeExt.of(context);
    final textTheme = Theme.of(context).textTheme;

    final filtered = widget.state.items.where((item) {
      final matchesCat =
          _selectedCategory == null || item.category == _selectedCategory;
      final q = _searchQuery.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          item.name.toLowerCase().contains(q) ||
          item.colorName.toLowerCase().contains(q) ||
          item.category.label.toLowerCase().contains(q);
      return matchesCat && matchesQuery;
    }).toList();

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => AddEditClothingScreen(state: widget.state),
            ),
          );
        },
        backgroundColor: scheme.primary,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        elevation: ext.isDark ? 0 : 4,
        child: const Icon(Icons.add_rounded, size: 26),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppColors.screenPadding,
                16,
                12,
                12,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('My Wardrobe', style: textTheme.headlineMedium),
                  SizedBox(
                    width: 48,
                    height: 48,
                    child: IconButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => FavoritesScreen(state: widget.state),
                          ),
                        );
                      },
                      tooltip: 'Favorites',
                      style: IconButton.styleFrom(
                        backgroundColor: scheme.surface,
                        side: ext.isDark ? BorderSide(color: ext.border) : null,
                      ),
                      icon: Icon(
                        Icons.favorite_border_rounded,
                        color: scheme.primary,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Search bar with clear button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppColors.screenPadding),
              child: TextField(
                controller: _searchCtrl,
                onChanged: (v) => setState(() => _searchQuery = v),
                decoration: InputDecoration(
                  hintText: 'Search clothes...',
                  prefixIcon: Icon(Icons.search_rounded, color: scheme.secondary, size: 20),
                  suffixIcon: _searchQuery.isEmpty
                      ? null
                      : IconButton(
                          tooltip: 'Clear search',
                          onPressed: () {
                            _searchCtrl.clear();
                            setState(() => _searchQuery = '');
                          },
                          icon: Icon(
                            Icons.close_rounded,
                            color: scheme.secondary,
                            size: 18,
                          ),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Category Filter Chips
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppColors.screenPadding),
                children: [
                  _FilterChip(
                    label: 'All',
                    active: _selectedCategory == null,
                    onTap: () => setState(() => _selectedCategory = null),
                  ),
                  ...ClothingCategory.values.map(
                    (cat) => Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: _FilterChip(
                        label: cat.label,
                        active: _selectedCategory == cat,
                        onTap: () => setState(() => _selectedCategory = cat),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 2-column Grid
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.checkroom_outlined, size: 44, color: scheme.secondary),
                            const SizedBox(height: 12),
                            Text('No matching items', style: textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text(
                              'Try another category or add a new clothing piece.',
                              textAlign: TextAlign.center,
                              style: textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(
                        AppColors.screenPadding,
                        0,
                        AppColors.screenPadding,
                        96,
                      ),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.84,
                      ),
                      itemCount: filtered.length,
                      itemBuilder: (context, idx) {
                        final item = filtered[idx];
                        return ClothingGridCard(
                          item: item,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => ClothingDetailScreen(
                                  state: widget.state,
                                  itemId: item.id,
                                ),
                              ),
                            );
                          },
                          onToggleFavorite: () => widget.state.toggleFavorite(item.id),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ext = WardrobeThemeExt.of(context);
    final textTheme = Theme.of(context).textTheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? scheme.primary : ext.surfaceAlt,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: textTheme.labelMedium?.copyWith(
            color: active ? Colors.white : scheme.onSurface,
          ),
        ),
      ),
    );
  }
}
