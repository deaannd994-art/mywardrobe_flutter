import 'package:flutter/material.dart';
import '../models/clothing_item.dart';
import '../models/outfit.dart';

/// Realistic neutral minimalist fashion seed data with Unsplash photo URLs
/// and safe category-icon fallbacks for offline use.
class SeedData {
  SeedData._();

  static const String editorialRackUrl =
      'https://images.unsplash.com/photo-1558769132-cb1aea458c5e?auto=format&fit=crop&w=900&q=80';
  static const String userAvatarUrl =
      'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80';

  static const List<MapEntry<String, Color>> paletteOptions = [
    MapEntry('Ivory Cream', Color(0xFFF3EDE1)),
    MapEntry('Warm Sand', Color(0xFFD9C6AD)),
    MapEntry('Oatmeal Beige', Color(0xFFCBB396)),
    MapEntry('Olive Mist', Color(0xFF9A9B83)),
    MapEntry('Warm Taupe', Color(0xFFB99B7B)),
    MapEntry('Terracotta', Color(0xFFA66C52)),
    MapEntry('Espresso', Color(0xFF6F4B37)),
    MapEntry('Dark Brown', Color(0xFF49382F)),
  ];

  static const List<String> sizeOptions = ['XS', 'S', 'M', 'L', 'XL'];
  static const List<String> occasionOptions = ['Campus', 'Casual', 'Work', 'Formal'];

  static List<ClothingItem> initialClothes() {
    final now = DateTime.now();
    return [
      ClothingItem(
        id: 'c1',
        name: 'Relaxed Linen Blouse',
        category: ClothingCategory.tops,
        colorName: 'Ivory Cream',
        color: const Color(0xFFF3EDE1),
        size: 'M',
        description:
            'Organic breathable linen shirt with matte shell buttons. Relaxed collar and draped sleeves ideal for calm, everyday layering.',
        imageUrl:
            'https://images.unsplash.com/photo-1598554747436-c9293d6a588f?auto=format&fit=crop&w=700&q=80',
        isFavorite: true,
        addedAt: now.subtract(const Duration(hours: 4)),
      ),
      ClothingItem(
        id: 'c2',
        name: 'Tailored Wide Trousers',
        category: ClothingCategory.bottoms,
        colorName: 'Warm Sand',
        color: const Color(0xFFD9C6AD),
        size: 'M',
        description:
            'High-waisted pleated cotton-twill trousers with a fluid wide leg. Pairs cleanly with tucked knits or structured outerwear.',
        imageUrl:
            'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?auto=format&fit=crop&w=700&q=80',
        isFavorite: true,
        addedAt: now.subtract(const Duration(days: 1)),
      ),
      ClothingItem(
        id: 'c3',
        name: 'Belted Minimal Trench',
        category: ClothingCategory.outerwear,
        colorName: 'Oatmeal Beige',
        color: const Color(0xFFCBB396),
        size: 'L',
        description:
            'Lightweight water-repellent trench coat with horn buttons and tie waist. Timeless neutral silhouette for transitional weather.',
        imageUrl:
            'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 2)),
      ),
      ClothingItem(
        id: 'c4',
        name: 'Suede Penny Loafers',
        category: ClothingCategory.shoes,
        colorName: 'Espresso',
        color: const Color(0xFF6F4B37),
        size: '39',
        description:
            'Supple calf-suede loafers with cushioned insole and low stacked heel for effortless campus and office comfort.',
        imageUrl:
            'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?auto=format&fit=crop&w=700&q=80',
        isFavorite: true,
        addedAt: now.subtract(const Duration(days: 3)),
      ),
      ClothingItem(
        id: 'c5',
        name: 'Woven Leather Tote',
        category: ClothingCategory.accessories,
        colorName: 'Terracotta',
        color: const Color(0xFFA66C52),
        size: 'OS',
        description:
            'Hand-woven vegetable-tanned tote with roomy interior for a 14-inch notebook, pouch, and daily essentials.',
        imageUrl:
            'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?auto=format&fit=crop&w=700&q=80',
        isFavorite: true,
        addedAt: now.subtract(const Duration(days: 4)),
      ),
      ClothingItem(
        id: 'c6',
        name: 'Ribbed Knit Cardigan',
        category: ClothingCategory.tops,
        colorName: 'Olive Mist',
        color: const Color(0xFF9A9B83),
        size: 'S',
        description:
            'Soft cotton-merino blend cardigan in muted olive. Comfortable boxy fit with subtle ribbed cuffs.',
        imageUrl:
            'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 5)),
      ),
      ClothingItem(
        id: 'c7',
        name: 'Pleated Midi Skirt',
        category: ClothingCategory.bottoms,
        colorName: 'Dark Brown',
        color: const Color(0xFF49382F),
        size: 'S',
        description:
            'Matte satin pleated skirt with gentle movement and hidden side zip. Transitions smoothly from daytime to formal events.',
        imageUrl:
            'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 6)),
      ),
      ClothingItem(
        id: 'c8',
        name: 'Saddle Leather Belt',
        category: ClothingCategory.accessories,
        colorName: 'Warm Taupe',
        color: const Color(0xFFB99B7B),
        size: 'M',
        description:
            'Minimal full-grain leather belt finished with a brushed antique buckle for quiet editorial polish.',
        imageUrl:
            'https://images.unsplash.com/photo-1624222247344-550fb60583dc?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 7)),
      ),
    ];
  }

  static List<Outfit> initialOutfits() {
    final now = DateTime.now();
    return [
      Outfit(
        id: 'o1',
        name: 'Campus Minimalist Look',
        occasion: 'Campus',
        matchedFengShui: true,
        slots: {
          ClothingCategory.tops: 'c1',
          ClothingCategory.bottoms: 'c2',
          ClothingCategory.outerwear: null,
          ClothingCategory.shoes: 'c4',
          ClothingCategory.accessories: 'c5',
        },
        createdAt: now.subtract(const Duration(days: 1)),
      ),
      Outfit(
        id: 'o2',
        name: 'Warm Workday Edit',
        occasion: 'Work',
        matchedFengShui: true,
        slots: {
          ClothingCategory.tops: 'c1',
          ClothingCategory.bottoms: 'c2',
          ClothingCategory.outerwear: 'c3',
          ClothingCategory.shoes: 'c4',
          ClothingCategory.accessories: 'c8',
        },
        createdAt: now.subtract(const Duration(days: 3)),
      ),
      Outfit(
        id: 'o3',
        name: 'Sunday Coffee Layers',
        occasion: 'Casual',
        matchedFengShui: false,
        slots: {
          ClothingCategory.tops: 'c6',
          ClothingCategory.bottoms: 'c7',
          ClothingCategory.outerwear: null,
          ClothingCategory.shoes: 'c4',
          ClothingCategory.accessories: 'c5',
        },
        createdAt: now.subtract(const Duration(days: 5)),
      ),
    ];
  }
}
