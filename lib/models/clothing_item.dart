import 'dart:typed_data';
import 'package:flutter/material.dart';

enum ClothingCategory {
  hijab('Hijab'),
  tops('Tops'),
  bottoms('Bottoms'),
  outerwear('Outerwear'),
  shoes('Shoes'),
  accessories('Accessories');

  final String label;
  const ClothingCategory(this.label);

  IconData get fallbackIcon {
    switch (this) {
      case ClothingCategory.hijab:
        return Icons.style_outlined;
      case ClothingCategory.tops:
        return Icons.checkroom_outlined;
      case ClothingCategory.bottoms:
        return Icons.straighten_outlined;
      case ClothingCategory.outerwear:
        return Icons.dry_cleaning_outlined;
      case ClothingCategory.shoes:
        return Icons.ice_skating_outlined;
      case ClothingCategory.accessories:
        return Icons.work_outline_rounded;
    }
  }
}

class ClothingItem {
  final String id;
  final String name;
  final ClothingCategory category;
  final String colorName;
  final Color color;
  final String size;
  final String description;
  final String imageUrl;
  final String? localImagePath;
  final Uint8List? localImageBytes;
  final bool isFavorite;
  final DateTime addedAt;

  const ClothingItem({
    required this.id,
    required this.name,
    required this.category,
    required this.colorName,
    required this.color,
    required this.size,
    required this.description,
    required this.imageUrl,
    this.localImagePath,
    this.localImageBytes,
    this.isFavorite = false,
    required this.addedAt,
  });

  bool get hasLocalImage =>
      (localImageBytes != null && localImageBytes!.isNotEmpty) ||
      (localImagePath != null && localImagePath!.isNotEmpty);

  bool get hasAnyImage => hasLocalImage || imageUrl.isNotEmpty;

  ClothingItem copyWith({
    String? id,
    String? name,
    ClothingCategory? category,
    String? colorName,
    Color? color,
    String? size,
    String? description,
    String? imageUrl,
    String? localImagePath,
    Uint8List? localImageBytes,
    bool clearLocalImage = false,
    bool? isFavorite,
    DateTime? addedAt,
  }) {
    return ClothingItem(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      colorName: colorName ?? this.colorName,
      color: color ?? this.color,
      size: size ?? this.size,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      localImagePath:
          clearLocalImage ? null : (localImagePath ?? this.localImagePath),
      localImageBytes:
          clearLocalImage ? null : (localImageBytes ?? this.localImageBytes),
      isFavorite: isFavorite ?? this.isFavorite,
      addedAt: addedAt ?? this.addedAt,
    );
  }
}
