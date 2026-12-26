import 'package:flutter/material.dart';
import '../models/clothing_item.dart';
import '../models/outfit.dart';

/// Rich neutral minimalist fashion seed dataset (32 items across 6 categories,
/// including a dedicated 12-color Hijab collection) with Unsplash image URLs
/// and safe category-icon fallbacks for offline use.
class SeedData {
  SeedData._();

  static const String editorialRackUrl =
      'https://images.unsplash.com/photo-1558769132-cb1aea458c5e?auto=format&fit=crop&w=900&q=80';
  static const String userAvatarUrl =
      'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80';

  static const List<MapEntry<String, Color>> paletteOptions = [
    MapEntry('Soft Cream', Color(0xFFF7F3EB)),
    MapEntry('Pure White', Color(0xFFFFFFFF)),
    MapEntry('Warm Beige', Color(0xFFE8DDCD)),
    MapEntry('Dusty Pink', Color(0xFFD8A7B1)),
    MapEntry('Terracotta', Color(0xFFA66C52)),
    MapEntry('Mocca', Color(0xFFB99B7B)),
    MapEntry('Sage Green', Color(0xFF9CAF88)),
    MapEntry('Olive', Color(0xFF6B705C)),
    MapEntry('Espresso Brown', Color(0xFF49382F)),
    MapEntry('Charcoal Grey', Color(0xFF4A4A4A)),
    MapEntry('Navy Blue', Color(0xFF2C3E50)),
    MapEntry('Jet Black', Color(0xFF1F1F1F)),
  ];

  static const List<String> sizeOptions = ['XS', 'S', 'M', 'L', 'XL'];
  static const List<String> occasionOptions = ['Campus', 'Casual', 'Work', 'Formal'];

  static List<ClothingItem> initialClothes() {
    final now = DateTime.now();
    return [
      // ---------------- HIJAB COLLECTION (12 items) ----------------
      ClothingItem(
        id: 'h1',
        name: 'Pashmina Ceruty',
        category: ClothingCategory.hijab,
        colorName: 'Soft Cream',
        color: const Color(0xFFF7F3EB),
        size: 'OS',
        description:
            'Lightweight airy ceruty babydoll pashmina in soft cream. Drapes gracefully for daily minimalist styling.',
        imageUrl:
            'https://images.unsplash.com/photo-1601924994987-69e26d50dc26?auto=format&fit=crop&w=700&q=80',
        isFavorite: true,
        addedAt: now.subtract(const Duration(hours: 2)),
      ),
      ClothingItem(
        id: 'h2',
        name: 'Pashmina Silk',
        category: ClothingCategory.hijab,
        colorName: 'Warm Beige',
        color: const Color(0xFFE8DDCD),
        size: 'OS',
        description:
            'Subtle matte-sheen silk pashmina in warm beige. Ideal for campus presentations and formal gatherings.',
        imageUrl:
            'https://images.unsplash.com/photo-1584917865442-de89df76afd3?auto=format&fit=crop&w=700&q=80',
        isFavorite: true,
        addedAt: now.subtract(const Duration(hours: 5)),
      ),
      ClothingItem(
        id: 'h3',
        name: 'Hijab Voal Terracotta',
        category: ClothingCategory.hijab,
        colorName: 'Terracotta',
        color: const Color(0xFFA66C52),
        size: 'OS',
        description:
            'Breathable everyday cotton voal square hijab in signature terracotta. Easy to shape and stays crisp all day.',
        imageUrl:
            'https://images.unsplash.com/photo-1520903920243-00d872a2d1c9?auto=format&fit=crop&w=700&q=80',
        isFavorite: true,
        addedAt: now.subtract(const Duration(hours: 8)),
      ),
      ClothingItem(
        id: 'h4',
        name: 'Pashmina Plisket',
        category: ClothingCategory.hijab,
        colorName: 'Dusty Pink',
        color: const Color(0xFFD8A7B1),
        size: 'OS',
        description:
            'Softly pleated no-iron pashmina in muted dusty pink. Adds gentle texture to cream and white outfits.',
        imageUrl:
            'https://images.unsplash.com/photo-1583744946564-b52ac1c389c8?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(hours: 12)),
      ),
      ClothingItem(
        id: 'h5',
        name: 'Hijab Segi Empat Sage',
        category: ClothingCategory.hijab,
        colorName: 'Sage Green',
        color: const Color(0xFF9CAF88),
        size: 'OS',
        description:
            'Cool breathable square hijab in calm sage green. Pairs effortlessly with linen whites and beige trousers.',
        imageUrl:
            'https://images.unsplash.com/photo-1576566588028-4147f3842f27?auto=format&fit=crop&w=700&q=80',
        isFavorite: true,
        addedAt: now.subtract(const Duration(days: 1)),
      ),
      ClothingItem(
        id: 'h6',
        name: 'Pashmina Kaos Olive',
        category: ClothingCategory.hijab,
        colorName: 'Olive',
        color: const Color(0xFF6B705C),
        size: 'OS',
        description:
            'Stretchy combed jersey pashmina in muted olive. Comfortable, pinless drape for relaxed errands and travel.',
        imageUrl:
            'https://images.unsplash.com/photo-1516762689617-e1cffcef479d?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 1, hours: 6)),
      ),
      ClothingItem(
        id: 'h7',
        name: 'Hijab Voal Premium Espresso',
        category: ClothingCategory.hijab,
        colorName: 'Espresso Brown',
        color: const Color(0xFF49382F),
        size: 'OS',
        description:
            'Fine laser-cut voal square hijab in rich espresso brown. Timeless staple for workwear and warm layering.',
        imageUrl:
            'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 2)),
      ),
      ClothingItem(
        id: 'h8',
        name: 'Pashmina Inner Mocca',
        category: ClothingCategory.hijab,
        colorName: 'Mocca',
        color: const Color(0xFFB99B7B),
        size: 'OS',
        description:
            '2-in-1 pashmina with sewn matching inner cap in soft mocca. Quick to wear while staying neatly secured.',
        imageUrl:
            'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 2, hours: 8)),
      ),
      ClothingItem(
        id: 'h9',
        name: 'Hijab Segi Empat Charcoal',
        category: ClothingCategory.hijab,
        colorName: 'Charcoal Grey',
        color: const Color(0xFF4A4A4A),
        size: 'OS',
        description:
            'Minimalist square hijab in balanced charcoal grey. Pairs sharply with tailored pants and white shirts.',
        imageUrl:
            'https://images.unsplash.com/photo-1485968579580-b6d095142e6e?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 3)),
      ),
      ClothingItem(
        id: 'h10',
        name: 'Pashmina Satin Navy',
        category: ClothingCategory.hijab,
        colorName: 'Navy Blue',
        color: const Color(0xFF2C3E50),
        size: 'OS',
        description:
            'Luminous matte-satin pashmina in deep navy blue. Elegant finish for evening dinners and formal attire.',
        imageUrl:
            'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 3, hours: 10)),
      ),
      ClothingItem(
        id: 'h11',
        name: 'Hijab Voal Pure White',
        category: ClothingCategory.hijab,
        colorName: 'Pure White',
        color: const Color(0xFFFFFFFF),
        size: 'OS',
        description:
            'Crisp, opaque voal square hijab in pure white. Essential clean base for bright daytime outfits.',
        imageUrl:
            'https://images.unsplash.com/photo-1469334031218-e382a71b716b?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 4)),
      ),
      ClothingItem(
        id: 'h12',
        name: 'Pashmina Crinkle Black',
        category: ClothingCategory.hijab,
        colorName: 'Jet Black',
        color: const Color(0xFF1F1F1F),
        size: 'OS',
        description:
            'Effortless crinkled cotton pashmina in jet black. Versatile, travel-friendly, and resistant to creases.',
        imageUrl:
            'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 4, hours: 6)),
      ),

      // ---------------- TOPS (5 items) ----------------
      ClothingItem(
        id: 't1',
        name: 'Linen Oversized Shirt',
        category: ClothingCategory.tops,
        colorName: 'Pure White',
        color: const Color(0xFFFFFFFF),
        size: 'M',
        description:
            'Relaxed organic linen button-down shirt with shell buttons. Breathable, crisp drape for warm climates.',
        imageUrl:
            'https://images.unsplash.com/photo-1598554747436-c9293d6a588f?auto=format&fit=crop&w=700&q=80',
        isFavorite: true,
        addedAt: now.subtract(const Duration(days: 5)),
      ),
      ClothingItem(
        id: 't2',
        name: 'Knit Cardigan Cream',
        category: ClothingCategory.tops,
        colorName: 'Soft Cream',
        color: const Color(0xFFF7F3EB),
        size: 'S',
        description:
            'Soft ribbed cotton-merino cardigan with tortoiseshell buttons. Ideal cozy layering piece.',
        imageUrl:
            'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 5, hours: 12)),
      ),
      ClothingItem(
        id: 't3',
        name: 'Basic Cotton Tee',
        category: ClothingCategory.tops,
        colorName: 'Jet Black',
        color: const Color(0xFF1F1F1F),
        size: 'M',
        description:
            'Heavyweight combed cotton long-line tee in jet black. Clean crew neck ideal under blazers or vests.',
        imageUrl:
            'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 6)),
      ),
      ClothingItem(
        id: 't4',
        name: 'Striped Longsleeve',
        category: ClothingCategory.tops,
        colorName: 'Navy Blue',
        color: const Color(0xFF2C3E50),
        size: 'M',
        description:
            'Classic Breton-inspired striped knit top in navy and white. Effortless smart-casual staple.',
        imageUrl:
            'https://images.unsplash.com/photo-1564257631407-4deb1f99d992?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 6, hours: 8)),
      ),
      ClothingItem(
        id: 't5',
        name: 'Satin Blouse Champagne',
        category: ClothingCategory.tops,
        colorName: 'Warm Beige',
        color: const Color(0xFFE8DDCD),
        size: 'S',
        description:
            'Fluid matte-satin blouse in champagne beige with softly gathered cuffs. Refined choice for formal days.',
        imageUrl:
            'https://images.unsplash.com/photo-1551163943-3f6a855d1153?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 7)),
      ),

      // ---------------- BOTTOMS (5 items) ----------------
      ClothingItem(
        id: 'b1',
        name: 'Wide Leg Trousers',
        category: ClothingCategory.bottoms,
        colorName: 'Warm Beige',
        color: const Color(0xFFE8DDCD),
        size: 'M',
        description:
            'High-waisted pleated cotton-twill trousers with a fluid wide leg. Clean editorial silhouette.',
        imageUrl:
            'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?auto=format&fit=crop&w=700&q=80',
        isFavorite: true,
        addedAt: now.subtract(const Duration(days: 7, hours: 6)),
      ),
      ClothingItem(
        id: 'b2',
        name: 'Straight Cut Jeans',
        category: ClothingCategory.bottoms,
        colorName: 'Navy Blue',
        color: const Color(0xFF2C3E50),
        size: 'M',
        description:
            'Structured non-stretch dark blue denim with clean straight hems for timeless everyday wear.',
        imageUrl:
            'https://images.unsplash.com/photo-1542272604-787c3835535d?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 8)),
      ),
      ClothingItem(
        id: 'b3',
        name: 'Pleated Skirt Terracotta',
        category: ClothingCategory.bottoms,
        colorName: 'Terracotta',
        color: const Color(0xFFA66C52),
        size: 'S',
        description:
            'Flowy accordion-pleated midi skirt in warm terracotta. Moves gracefully with cream tops and loafers.',
        imageUrl:
            'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 8, hours: 10)),
      ),
      ClothingItem(
        id: 'b4',
        name: 'Linen Culottes Olive',
        category: ClothingCategory.bottoms,
        colorName: 'Olive',
        color: const Color(0xFF6B705C),
        size: 'M',
        description:
            'Airy wide culottes crafted from washed olive linen blend with concealed side pockets.',
        imageUrl:
            'https://images.unsplash.com/photo-1506629082955-511b1aa562c8?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 9)),
      ),
      ClothingItem(
        id: 'b5',
        name: 'Tailored Ankle Pants',
        category: ClothingCategory.bottoms,
        colorName: 'Charcoal Grey',
        color: const Color(0xFF4A4A4A),
        size: 'S',
        description:
            'Sharp pressed charcoal trousers tailored to the ankle for understated office polish.',
        imageUrl:
            'https://images.unsplash.com/photo-1509631179647-0177331693ae?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 9, hours: 8)),
      ),

      // ---------------- OUTERWEAR (4 items) ----------------
      ClothingItem(
        id: 'ow1',
        name: 'Minimalist Blazer',
        category: ClothingCategory.outerwear,
        colorName: 'Mocca',
        color: const Color(0xFFB99B7B),
        size: 'M',
        description:
            'Single-breasted relaxed blazer in warm brown mocca. Elevates tees and trousers instantly.',
        imageUrl:
            'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 10)),
      ),
      ClothingItem(
        id: 'ow2',
        name: 'Belted Trench Coat',
        category: ClothingCategory.outerwear,
        colorName: 'Warm Taupe',
        color: const Color(0xFFB99B7B),
        size: 'L',
        description:
            'Water-repellent classic belted trench in neutral taupe with storm flaps and horn buttons.',
        imageUrl:
            'https://images.unsplash.com/photo-1544441893-675973e31985?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 10, hours: 10)),
      ),
      ClothingItem(
        id: 'ow3',
        name: 'Relaxed Denim Jacket',
        category: ClothingCategory.outerwear,
        colorName: 'Blue',
        color: const Color(0xFF4B7099),
        size: 'M',
        description:
            'Classic light-wash cotton denim jacket for breezy campus mornings and casual weekends.',
        imageUrl:
            'https://images.unsplash.com/photo-1576995853123-5a10305d93c0?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 11)),
      ),
      ClothingItem(
        id: 'ow4',
        name: 'Structured Knit Vest',
        category: ClothingCategory.outerwear,
        colorName: 'Oatmeal Beige',
        color: const Color(0xFFCBB396),
        size: 'S',
        description:
            'Sleeveless ribbed knit vest in soft oatmeal beige designed to layer cleanly over white shirts.',
        imageUrl:
            'https://images.unsplash.com/photo-1525507119028-ed4c629a60a3?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 11, hours: 8)),
      ),

      // ---------------- SHOES (3 items) ----------------
      ClothingItem(
        id: 's1',
        name: 'Leather Loafers Espresso',
        category: ClothingCategory.shoes,
        colorName: 'Espresso Brown',
        color: const Color(0xFF49382F),
        size: '39',
        description:
            'Soft calf-leather penny loafers with cushioned footbed for all-day campus and office wear.',
        imageUrl:
            'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?auto=format&fit=crop&w=700&q=80',
        isFavorite: true,
        addedAt: now.subtract(const Duration(days: 12)),
      ),
      ClothingItem(
        id: 's2',
        name: 'Minimalist Sneakers',
        category: ClothingCategory.shoes,
        colorName: 'Pure White',
        color: const Color(0xFFFFFFFF),
        size: '39',
        description:
            'Clean low-profile white leather sneakers with subtle tonal stitching.',
        imageUrl:
            'https://images.unsplash.com/photo-1549298916-b41d501d3772?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 12, hours: 10)),
      ),
      ClothingItem(
        id: 's3',
        name: 'Strappy Sandals Beige',
        category: ClothingCategory.shoes,
        colorName: 'Warm Beige',
        color: const Color(0xFFE8DDCD),
        size: '38',
        description:
            'Minimalist flat sandals in nude beige for warm sunny afternoons and resort layering.',
        imageUrl:
            'https://images.unsplash.com/photo-1562273138-f46be4ebdf33?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 13)),
      ),

      // ---------------- ACCESSORIES (3 items) ----------------
      ClothingItem(
        id: 'a1',
        name: 'Structured Tote Bag',
        category: ClothingCategory.accessories,
        colorName: 'Terracotta',
        color: const Color(0xFFA66C52),
        size: 'OS',
        description:
            'Architectural tan-terracotta leather tote sized for a 14-inch laptop, journal, and daily essentials.',
        imageUrl:
            'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?auto=format&fit=crop&w=700&q=80',
        isFavorite: true,
        addedAt: now.subtract(const Duration(days: 13, hours: 8)),
      ),
      ClothingItem(
        id: 'a2',
        name: 'Minimalist Gold Watch',
        category: ClothingCategory.accessories,
        colorName: 'Warm Beige',
        color: const Color(0xFFD6B45A),
        size: 'OS',
        description:
            'Slim brushed-gold dial watch with understated leather strap for quiet editorial refinement.',
        imageUrl:
            'https://images.unsplash.com/photo-1524592094714-0f0654e20314?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 14)),
      ),
      ClothingItem(
        id: 'a3',
        name: 'Silk Scarf Belt Black',
        category: ClothingCategory.accessories,
        colorName: 'Jet Black',
        color: const Color(0xFF1F1F1F),
        size: 'OS',
        description:
            'Multi-use black silk-twill accent belt that doubles neatly as a bag handle scarf.',
        imageUrl:
            'https://images.unsplash.com/photo-1624222247344-550fb60583dc?auto=format&fit=crop&w=700&q=80',
        isFavorite: false,
        addedAt: now.subtract(const Duration(days: 14, hours: 10)),
      ),
    ];
  }

  static List<Outfit> initialOutfits() {
    final now = DateTime.now();
    return [
      Outfit(
        id: 'o1',
        name: 'Campus Minimalist Hijab',
        occasion: 'Campus',
        matchedFengShui: true,
        slots: {
          ClothingCategory.hijab: 'h1',
          ClothingCategory.tops: 't1',
          ClothingCategory.bottoms: 'b1',
          ClothingCategory.outerwear: null,
          ClothingCategory.shoes: 's1',
          ClothingCategory.accessories: 'a1',
        },
        createdAt: now.subtract(const Duration(days: 1)),
      ),
      Outfit(
        id: 'o2',
        name: 'Sage & Cream Workday',
        occasion: 'Work',
        matchedFengShui: true,
        slots: {
          ClothingCategory.hijab: 'h5',
          ClothingCategory.tops: 't5',
          ClothingCategory.bottoms: 'b5',
          ClothingCategory.outerwear: 'ow1',
          ClothingCategory.shoes: 's1',
          ClothingCategory.accessories: 'a2',
        },
        createdAt: now.subtract(const Duration(days: 3)),
      ),
      Outfit(
        id: 'o3',
        name: 'Terracotta Weekend Layers',
        occasion: 'Casual',
        matchedFengShui: true,
        slots: {
          ClothingCategory.hijab: 'h3',
          ClothingCategory.tops: 't2',
          ClothingCategory.bottoms: 'b4',
          ClothingCategory.outerwear: null,
          ClothingCategory.shoes: 's2',
          ClothingCategory.accessories: 'a1',
        },
        createdAt: now.subtract(const Duration(days: 5)),
      ),
    ];
  }
}
