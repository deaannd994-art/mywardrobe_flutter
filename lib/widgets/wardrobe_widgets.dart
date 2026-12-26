import 'package:flutter/material.dart';
import '../models/clothing_item.dart';
import '../theme/app_theme.dart';

/// Safe editorial fashion image with soft color-tinted fallback for offline use.
class EditorialClothingImage extends StatelessWidget {
  final String imageUrl;
  final Color fallbackColor;
  final IconData fallbackIcon;
  final double borderRadius;
  final BoxFit fit;

  const EditorialClothingImage({
    super.key,
    required this.imageUrl,
    required this.fallbackColor,
    required this.fallbackIcon,
    this.borderRadius = 12,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    final ext = WardrobeThemeExt.of(context);
    final iconColor = fallbackColor.computeLuminance() > 0.55
        ? const Color(0xFF49382F)
        : Colors.white.withValues(alpha: 0.9);
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        color: fallbackColor.withValues(alpha: ext.isDark ? 0.92 : 1),
        child: Image.network(
          imageUrl,
          fit: fit,
          width: double.infinity,
          height: double.infinity,
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return Center(
              child: Icon(
                fallbackIcon,
                size: 32,
                color: iconColor.withValues(alpha: 0.45),
              ),
            );
          },
          errorBuilder: (context, error, stack) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(fallbackIcon, size: 34, color: iconColor.withValues(alpha: 0.72)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Reusable 2-column clothing card matching the Figma design spec.
class ClothingGridCard extends StatelessWidget {
  final ClothingItem item;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;
  final String? badgeLabel;

  const ClothingGridCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.onToggleFavorite,
    this.badgeLabel,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ext = WardrobeThemeExt.of(context);
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: editorialCardDecoration(context, radius: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: EditorialClothingImage(
                      imageUrl: item.imageUrl,
                      fallbackColor: item.color,
                      fallbackIcon: item.category.fallbackIcon,
                      borderRadius: 12,
                    ),
                  ),
                  if (badgeLabel != null)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: scheme.surface.withValues(alpha: 0.92),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          badgeLabel!,
                          style: textTheme.labelSmall?.copyWith(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: scheme.primary,
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: InkWell(
                      onTap: onToggleFavorite,
                      borderRadius: BorderRadius.circular(999),
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: scheme.surface.withValues(alpha: ext.isDark ? 0.88 : 0.92),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          item.isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                          size: 16,
                          color: item.isFavorite ? scheme.primary : scheme.secondary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              item.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.titleSmall?.copyWith(fontSize: 13),
            ),
            const SizedBox(height: 2),
            Text(
              '${item.category.label} · ${item.size}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelSmall?.copyWith(fontSize: 11.5),
            ),
          ],
        ),
      ),
    );
  }
}

/// Minimalist circular Sun/Moon icon button (min 48×48px tap target).
class ThemeToggleIconButton extends StatelessWidget {
  final bool isDark;
  final VoidCallback onPressed;

  const ThemeToggleIconButton({
    super.key,
    required this.isDark,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ext = WardrobeThemeExt.of(context);
    return SizedBox(
      width: 48,
      height: 48,
      child: IconButton(
        onPressed: onPressed,
        tooltip: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
        style: IconButton.styleFrom(
          backgroundColor: isDark ? ext.surfaceAlt : scheme.surface,
          side: BorderSide(color: ext.border),
          minimumSize: const Size(40, 40),
        ),
        icon: Icon(
          isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
          size: 18,
          color: isDark ? scheme.primary : scheme.secondary,
        ),
      ),
    );
  }
}
