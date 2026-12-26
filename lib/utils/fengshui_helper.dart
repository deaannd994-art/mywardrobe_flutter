import 'package:flutter/material.dart';
import '../models/clothing_item.dart';

enum FengShuiElement {
  wood('Wood', 'Fresh & Creative'),
  fire('Fire', 'Warm & Expressive'),
  earth('Earth', 'Harmonious Day'),
  metal('Metal', 'Clear & Refined'),
  water('Water', 'Calm & Flowing');

  final String nameLabel;
  final String moodTag;
  const FengShuiElement(this.nameLabel, this.moodTag);
}

class FengShuiColorSwatch {
  final String label;
  final Color color;
  final List<String> keywords;

  const FengShuiColorSwatch({
    required this.label,
    required this.color,
    required this.keywords,
  });
}

class DailyFengShuiRecommendation {
  final DateTime date;
  final FengShuiElement element;
  final String dayLabel;
  final String stylingTip;
  final String fullInsight;
  final List<FengShuiColorSwatch> luckyColors;
  final List<FengShuiColorSwatch> minimizeColors;

  const DailyFengShuiRecommendation({
    required this.date,
    required this.element,
    required this.dayLabel,
    required this.stylingTip,
    required this.fullInsight,
    required this.luckyColors,
    required this.minimizeColors,
  });

  bool itemMatches(ClothingItem item) {
    final normalized = item.colorName.toLowerCase();
    for (final sw in luckyColors) {
      for (final kw in sw.keywords) {
        if (normalized.contains(kw)) return true;
      }
    }
    return false;
  }

  /// Compute a subtle 0–100 harmony score based on how many selected pieces
  /// align with today's Feng Shui palette.
  String harmonyLabel(List<ClothingItem> items) {
    if (items.isEmpty) return 'Select items to check harmony';
    final matches = items.where(itemMatches).length;
    final ratio = matches / items.length;
    if (ratio >= 0.7) {
      return 'Color Harmony: High · ${element.nameLabel} Balance';
    }
    if (ratio >= 0.4) {
      return 'Color Harmony: Balanced · ${element.nameLabel}';
    }
    return 'Color Harmony: Subtle · Add a ${luckyColors.first.label} piece';
  }
}

class FengShuiHelper {
  FengShuiHelper._();

  static const List<String> _weekdays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  static const List<String> _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  static String formatDate(DateTime d) {
    final day = _weekdays[(d.weekday - 1).clamp(0, 6)];
    final month = _months[(d.month - 1).clamp(0, 11)];
    return '$day · ${d.day} $month';
  }

  /// Deterministic daily mapping from calendar date -> Feng Shui Element.
  /// Optional [preferredElement] lets the user personalize via Profile preferences.
  static DailyFengShuiRecommendation forDate(
    DateTime date, {
    FengShuiElement? preferredElement,
  }) {
    final element = preferredElement ?? _elementForWeekday(date.weekday);
    final label = formatDate(date);

    switch (element) {
      case FengShuiElement.wood:
        return DailyFengShuiRecommendation(
          date: date,
          element: element,
          dayLabel: label,
          stylingTip:
              'Invite fresh momentum with olive knits, organic linen, and soft cream.',
          fullInsight:
              'A growth-oriented day. Breathable natural weaves in muted green, ivory, and warm wood tones encourage creativity and calm movement.',
          luckyColors: const [
            FengShuiColorSwatch(
              label: 'Olive',
              color: Color(0xFF9A9B83),
              keywords: ['olive', 'sage', 'green', 'moss'],
            ),
            FengShuiColorSwatch(
              label: 'Soft Cream',
              color: Color(0xFFF3EDE1),
              keywords: ['cream', 'ivory', 'white', 'linen'],
            ),
            FengShuiColorSwatch(
              label: 'Warm Brown',
              color: Color(0xFFB99B7B),
              keywords: ['brown', 'taupe', 'camel', 'sand', 'mocca', 'tan'],
            ),
            FengShuiColorSwatch(
              label: 'Slate Blue',
              color: Color(0xFF6B7F8C),
              keywords: ['blue', 'slate', 'navy', 'denim'],
            ),
          ],
          minimizeColors: const [
            FengShuiColorSwatch(
              label: 'Stark White',
              color: Color(0xFFE6E6E8),
              keywords: ['silver'],
            ),
            FengShuiColorSwatch(
              label: 'Cool Grey',
              color: Color(0xFF8C8D91),
              keywords: ['grey', 'gray'],
            ),
          ],
        );

      case FengShuiElement.fire:
        return DailyFengShuiRecommendation(
          date: date,
          element: element,
          dayLabel: label,
          stylingTip:
              'Bring quiet warmth with terracotta accents balanced by soft beige.',
          fullInsight:
              'An expressive, radiant day. Pair grounded warm terracotta or rust tones with airy cream layers so your look stays refined and effortless.',
          luckyColors: const [
            FengShuiColorSwatch(
              label: 'Terracotta',
              color: Color(0xFFA66C52),
              keywords: ['terracotta', 'rust', 'clay', 'brick'],
            ),
            FengShuiColorSwatch(
              label: 'Warm Blush',
              color: Color(0xFFDAB7A2),
              keywords: ['blush', 'rose', 'peach', 'pink'],
            ),
            FengShuiColorSwatch(
              label: 'Soft Cream',
              color: Color(0xFFF3EDE1),
              keywords: ['cream', 'ivory', 'linen'],
            ),
            FengShuiColorSwatch(
              label: 'Olive',
              color: Color(0xFF9A9B83),
              keywords: ['olive', 'sage', 'green'],
            ),
          ],
          minimizeColors: const [
            FengShuiColorSwatch(
              label: 'Jet Black',
              color: Color(0xFF3E3B3A),
              keywords: ['black'],
            ),
            FengShuiColorSwatch(
              label: 'Deep Navy',
              color: Color(0xFF475666),
              keywords: ['navy'],
            ),
          ],
        );

      case FengShuiElement.earth:
        return DailyFengShuiRecommendation(
          date: date,
          element: element,
          dayLabel: label,
          stylingTip:
              'Ground your energy today with breathable neutrals and soft earth tones.',
          fullInsight:
              'A calm, grounding day. Soft warm neutrals, terracotta highlights, and tactile fabrics support steady focus and effortless poise.',
          luckyColors: const [
            FengShuiColorSwatch(
              label: 'Terracotta',
              color: Color(0xFFA66C52),
              keywords: ['terracotta', 'clay', 'rust', 'saddle'],
            ),
            FengShuiColorSwatch(
              label: 'Soft Cream',
              color: Color(0xFFF3EDE1),
              keywords: ['cream', 'ivory', 'white', 'linen'],
            ),
            FengShuiColorSwatch(
              label: 'Warm Taupe',
              color: Color(0xFFB99B7B),
              keywords: ['taupe', 'sand', 'beige', 'oatmeal', 'brown', 'espresso', 'mocca', 'tan', 'gold'],
            ),
            FengShuiColorSwatch(
              label: 'Olive',
              color: Color(0xFF9A9B83),
              keywords: ['olive', 'sage'],
            ),
          ],
          minimizeColors: const [
            FengShuiColorSwatch(
              label: 'Cool Slate',
              color: Color(0xFF5D7082),
              keywords: ['slate', 'blue'],
            ),
            FengShuiColorSwatch(
              label: 'Charcoal',
              color: Color(0xFF58585A),
              keywords: ['charcoal', 'black'],
            ),
          ],
        );

      case FengShuiElement.metal:
        return DailyFengShuiRecommendation(
          date: date,
          element: element,
          dayLabel: label,
          stylingTip:
              'Lean into crisp tailoring with ivory, warm stone, and structured neutrals.',
          fullInsight:
              'A focused, clarifying day. Clean silhouettes in cream, oatmeal, and warm stone bring poised editorial minimalism to meetings or study.',
          luckyColors: const [
            FengShuiColorSwatch(
              label: 'Ivory Cream',
              color: Color(0xFFF3EDE1),
              keywords: ['ivory', 'cream', 'white'],
            ),
            FengShuiColorSwatch(
              label: 'Oatmeal',
              color: Color(0xFFCBB396),
              keywords: ['oatmeal', 'sand', 'beige', 'stone'],
            ),
            FengShuiColorSwatch(
              label: 'Soft Grey',
              color: Color(0xFFB7B2AB),
              keywords: ['grey', 'gray', 'taupe', 'charcoal'],
            ),
            FengShuiColorSwatch(
              label: 'Espresso',
              color: Color(0xFF6F4B37),
              keywords: ['espresso', 'dark brown', 'brown'],
            ),
          ],
          minimizeColors: const [
            FengShuiColorSwatch(
              label: 'Bright Red',
              color: Color(0xFF9E5A50),
              keywords: ['red'],
            ),
            FengShuiColorSwatch(
              label: 'Deep Rust',
              color: Color(0xFF8C5540),
              keywords: ['rust'],
            ),
          ],
        );

      case FengShuiElement.water:
        return DailyFengShuiRecommendation(
          date: date,
          element: element,
          dayLabel: label,
          stylingTip:
              'Keep silhouettes fluid using dark cocoa, soft stone, and muted blue.',
          fullInsight:
              'A reflective, flowing day. Draped trousers, knit cardigans, and deep espresso tones create calm depth without feeling heavy.',
          luckyColors: const [
            FengShuiColorSwatch(
              label: 'Dark Brown',
              color: Color(0xFF49382F),
              keywords: ['dark brown', 'espresso', 'cocoa', 'charcoal', 'black'],
            ),
            FengShuiColorSwatch(
              label: 'Muted Blue',
              color: Color(0xFF5D7082),
              keywords: ['blue', 'navy', 'slate', 'denim'],
            ),
            FengShuiColorSwatch(
              label: 'Warm Sand',
              color: Color(0xFFD9C6AD),
              keywords: ['sand', 'beige', 'oatmeal'],
            ),
            FengShuiColorSwatch(
              label: 'Ivory',
              color: Color(0xFFF3EDE1),
              keywords: ['ivory', 'cream', 'white'],
            ),
          ],
          minimizeColors: const [
            FengShuiColorSwatch(
              label: 'Ochre',
              color: Color(0xFFC2A06B),
              keywords: ['yellow', 'ochre'],
            ),
            FengShuiColorSwatch(
              label: 'Clay',
              color: Color(0xFFA66C52),
              keywords: ['orange'],
            ),
          ],
        );
    }
  }

  static FengShuiElement _elementForWeekday(int weekday) {
    // Balanced editorial cycle:
    // Mon=Water, Tue=Fire, Wed=Metal, Thu=Wood, Fri=Metal, Sat=Earth, Sun=Earth
    switch (weekday) {
      case DateTime.monday:
        return FengShuiElement.water;
      case DateTime.tuesday:
        return FengShuiElement.fire;
      case DateTime.wednesday:
        return FengShuiElement.metal;
      case DateTime.thursday:
        return FengShuiElement.wood;
      case DateTime.friday:
        return FengShuiElement.metal;
      case DateTime.saturday:
      case DateTime.sunday:
      default:
        return FengShuiElement.earth;
    }
  }
}
