import 'package:flutter/material.dart';
import '../state/wardrobe_state.dart';
import '../theme/app_theme.dart';
import '../widgets/wardrobe_widgets.dart';
import 'add_edit_clothing_screen.dart';

class ClothingDetailScreen extends StatelessWidget {
  final WardrobeState state;
  final String itemId;

  const ClothingDetailScreen({
    super.key,
    required this.state,
    required this.itemId,
  });

  Future<void> _confirmDelete(BuildContext context, String name) async {
    final ext = WardrobeThemeExt.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Item?'),
        content: Text('Remove "$name" from your wardrobe catalog?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: ext.danger,
              minimumSize: const Size(92, 44),
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      state.deleteItem(itemId);
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Removed "$name".')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final item = state.findItemById(itemId);
        if (item == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Item not found.')),
          );
        }

        final scheme = Theme.of(context).colorScheme;
        final ext = WardrobeThemeExt.of(context);
        final textTheme = Theme.of(context).textTheme;

        return Scaffold(
          body: Column(
            children: [
              // Large rounded hero photo with floating Back & Favorite controls
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.44,
                width: double.infinity,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          bottom: Radius.circular(26),
                        ),
                        child: EditorialClothingImage(
                          imageUrl: item.imageUrl,
                          fallbackColor: item.color,
                          fallbackIcon: item.category.fallbackIcon,
                          borderRadius: 0,
                        ),
                      ),
                    ),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppColors.screenPadding,
                          vertical: 8,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _FloatingCircleButton(
                              icon: Icons.arrow_back_ios_new_rounded,
                              iconColor: scheme.onSurface,
                              onTap: () => Navigator.of(context).pop(),
                            ),
                            _FloatingCircleButton(
                              icon: item.isFavorite
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              iconColor: item.isFavorite
                                  ? scheme.primary
                                  : scheme.secondary,
                              onTap: () => state.toggleFavorite(item.id),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Detail sheet
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    AppColors.screenPadding,
                    22,
                    AppColors.screenPadding,
                    16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(item.name, style: textTheme.headlineSmall),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: ext.surfaceAlt,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              item.category.label,
                              style: textTheme.labelMedium,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Metadata row (Color swatch + name, Size)
                      Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                              decoration: editorialCardDecoration(context, radius: 14),
                              child: Row(
                                children: [
                                  Container(
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      color: item.color,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: scheme.onSurface.withValues(alpha: 0.2),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      item.colorName,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: textTheme.titleSmall,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 2,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                              decoration: editorialCardDecoration(context, radius: 14),
                              alignment: Alignment.center,
                              child: Text(
                                'Size ${item.size}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.titleSmall,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Description section
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: editorialCardDecoration(context, radius: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Description', style: textTheme.titleMedium),
                            const SizedBox(height: 6),
                            Text(
                              item.description,
                              style: textTheme.bodyLarge?.copyWith(
                                color: ext.textSecondary,
                                height: 1.55,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom action bar: Delete (outline) + Edit Item (Terracotta)
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppColors.screenPadding,
                    8,
                    AppColors.screenPadding,
                    16,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _confirmDelete(context, item.name),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: ext.danger,
                            side: BorderSide(color: ext.danger, width: 1.4),
                          ),
                          icon: const Icon(Icons.delete_outline_rounded, size: 18),
                          label: const Text('Delete'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => AddEditClothingScreen(
                                  state: state,
                                  existingItem: item,
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.edit_outlined, size: 18),
                          label: const Text('Edit Item'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _FloatingCircleButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _FloatingCircleButton({
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surface.withValues(alpha: 0.92),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 48,
          height: 48,
          child: Icon(icon, size: 20, color: iconColor),
        ),
      ),
    );
  }
}
