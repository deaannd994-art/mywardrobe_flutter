import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../models/clothing_item.dart';
import '../theme/app_theme.dart';
import 'local_image_stub.dart'
    if (dart.library.io) 'local_image_io.dart';

/// Reusable cross-platform clothing image viewer.
///
/// Rendering priority:
/// 1. [localImageBytes] (`Image.memory`) — Web-safe & instant preview
/// 2. [localImagePath] (`Image.file` on mobile/desktop via conditional import)
/// 3. [imageUrl] (`Image.network`) — seeded or remote URLs
/// 4. Minimalist color-tinted placeholder with [fallbackIcon] (`Icons.checkroom`)
class ClothingImageView extends StatelessWidget {
  final String? imageUrl;
  final String? localImagePath;
  final Uint8List? localImageBytes;
  final Color fallbackColor;
  final IconData fallbackIcon;
  final double borderRadius;
  final BoxFit fit;

  const ClothingImageView({
    super.key,
    this.imageUrl,
    this.localImagePath,
    this.localImageBytes,
    required this.fallbackColor,
    this.fallbackIcon = Icons.checkroom,
    this.borderRadius = 12,
    this.fit = BoxFit.cover,
  });

  /// Convenience constructor directly from a [ClothingItem].
  factory ClothingImageView.fromItem(
    ClothingItem item, {
    Key? key,
    double borderRadius = 12,
    BoxFit fit = BoxFit.cover,
  }) {
    return ClothingImageView(
      key: key,
      imageUrl: item.imageUrl,
      localImagePath: item.localImagePath,
      localImageBytes: item.localImageBytes,
      fallbackColor: item.color,
      fallbackIcon: item.category.fallbackIcon,
      borderRadius: borderRadius,
      fit: fit,
    );
  }

  Widget _buildFallback(Color iconColor) {
    return Center(
      child: Icon(
        fallbackIcon,
        size: 34,
        color: iconColor.withValues(alpha: 0.72),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ext = WardrobeThemeExt.of(context);
    final iconColor = fallbackColor.computeLuminance() > 0.55
        ? const Color(0xFF49382F)
        : Colors.white.withValues(alpha: 0.9);

    Widget content;
    if (localImageBytes != null && localImageBytes!.isNotEmpty) {
      content = Image.memory(
        localImageBytes!,
        fit: fit,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (context, error, stack) => _buildFallback(iconColor),
      );
    } else if (!kIsWeb && localImagePath != null && localImagePath!.isNotEmpty) {
      content = buildLocalFileImage(
        localImagePath!,
        fit: fit,
        onError: () => _buildFallback(iconColor),
      );
    } else if (imageUrl != null && imageUrl!.trim().isNotEmpty) {
      content = Image.network(
        imageUrl!,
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
        errorBuilder: (context, error, stack) => _buildFallback(iconColor),
      );
    } else {
      content = _buildFallback(iconColor);
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        color: fallbackColor.withValues(alpha: ext.isDark ? 0.92 : 1),
        child: content,
      ),
    );
  }
}
