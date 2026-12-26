import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../data/seed_data.dart';

/// Result of extracting the dominant color from a clothing photo.
class DetectedClothingColor {
  /// The actual dominant RGB color sampled from the center region of the image.
  final Color exactColor;

  /// Human-friendly fashion color name compatible with [FengShuiHelper].
  final String colorName;

  /// Closest swatch in [SeedData.paletteOptions] for auto-selecting the UI dot.
  final MapEntry<String, Color> paletteMatch;

  const DetectedClothingColor({
    required this.exactColor,
    required this.colorName,
    required this.paletteMatch,
  });
}

/// Fast, Web-safe & Mobile-safe dominant color detector using Flutter's built-in
/// `dart:ui` image codec (no heavy native plugins or `dart:io` required).
class ColorDetector {
  ColorDetector._();

  /// Broad editorial & everyday fashion color dictionary mapped to RGB centers.
  /// Names align with keywords used in [FengShuiHelper].
  static const List<MapEntry<String, Color>> _namedColors = [
    MapEntry('Jet Black', Color(0xFF1F1F1F)),
    MapEntry('Charcoal Grey', Color(0xFF4A4A4A)),
    MapEntry('Grey', Color(0xFF8E8E93)),
    MapEntry('Pure White', Color(0xFFFFFFFF)),
    MapEntry('Soft Cream', Color(0xFFF7F3EB)),
    MapEntry('Warm Beige', Color(0xFFE8DDCD)),
    MapEntry('Oatmeal Beige', Color(0xFFCBB396)),
    MapEntry('Mocca', Color(0xFFB99B7B)),
    MapEntry('Warm Taupe', Color(0xFFB0957A)),
    MapEntry('Tan', Color(0xFFA67C52)),
    MapEntry('Brown', Color(0xFF7B563E)),
    MapEntry('Espresso Brown', Color(0xFF49382F)),
    MapEntry('Terracotta', Color(0xFFA66C52)),
    MapEntry('Rust', Color(0xFF9C4E35)),
    MapEntry('Olive', Color(0xFF6B705C)),
    MapEntry('Sage Green', Color(0xFF9CAF88)),
    MapEntry('Navy Blue', Color(0xFF2C3E50)),
    MapEntry('Blue', Color(0xFF4B7099)),
    MapEntry('Slate Blue', Color(0xFF6B7F8C)),
    MapEntry('Red', Color(0xFFA63D3D)),
    MapEntry('Dusty Pink', Color(0xFFD8A7B1)),
    MapEntry('Gold', Color(0xFFD6B45A)),
  ];

  /// Extract dominant clothing color from an [XFile] (safe on Android, iOS, and Web).
  static Future<DetectedClothingColor?> detectFromXFile(XFile file) async {
    try {
      final bytes = await file.readAsBytes();
      return await detectFromBytes(bytes);
    } catch (_) {
      return null;
    }
  }

  /// Downsamples [bytes] to a compact 64×64 frame, focuses on the center 50%
  /// region (to reduce wall/background bias), quantizes RGB into up to 8-step
  /// buckets, and returns the dominant color mapped to the closest name.
  static Future<DetectedClothingColor?> detectFromBytes(Uint8List bytes) async {
    if (bytes.isEmpty) return null;
    ui.Codec? codec;
    ui.Image? image;
    try {
      codec = await ui.instantiateImageCodec(
        bytes,
        targetWidth: 64,
        targetHeight: 64,
      );
      final frame = await codec.getNextFrame();
      image = frame.image;
      final byteData = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
      if (byteData == null) return null;

      final pixels = byteData.buffer.asUint8List();
      final w = image.width;
      final h = image.height;

      // Focus on center region (25%..75% on both axes) where garments typically sit.
      final startX = (w * 0.25).floor();
      final endX = (w * 0.75).ceil().clamp(startX + 1, w);
      final startY = (h * 0.25).floor();
      final endY = (h * 0.75).ceil().clamp(startY + 1, h);

      // Quantized color buckets: key = (r>>4)<<8 | (g>>4)<<4 | (b>>4)
      final bucketCounts = <int, int>{};
      final bucketR = <int, int>{};
      final bucketG = <int, int>{};
      final bucketB = <int, int>{};

      for (var y = startY; y < endY; y++) {
        for (var x = startX; x < endX; x++) {
          final offset = (y * w + x) * 4;
          if (offset + 3 >= pixels.length) continue;
          final r = pixels[offset];
          final g = pixels[offset + 1];
          final b = pixels[offset + 2];
          final a = pixels[offset + 3];
          if (a < 128) continue; // Ignore transparent pixels

          final key = ((r >> 4) << 8) | ((g >> 4) << 4) | (b >> 4);
          bucketCounts[key] = (bucketCounts[key] ?? 0) + 1;
          bucketR[key] = (bucketR[key] ?? 0) + r;
          bucketG[key] = (bucketG[key] ?? 0) + g;
          bucketB[key] = (bucketB[key] ?? 0) + b;
        }
      }

      if (bucketCounts.isEmpty) return null;

      // Pick the single most frequent bucket (mode) inside the center region.
      int bestKey = bucketCounts.keys.first;
      int bestCount = -1;
      bucketCounts.forEach((key, count) {
        if (count > bestCount) {
          bestCount = count;
          bestKey = key;
        }
      });

      final avgR = (bucketR[bestKey]! / bestCount).round().clamp(0, 255);
      final avgG = (bucketG[bestKey]! / bestCount).round().clamp(0, 255);
      final avgB = (bucketB[bestKey]! / bestCount).round().clamp(0, 255);

      return mapColor(Color.fromARGB(255, avgR, avgG, avgB));
    } catch (_) {
      return null;
    } finally {
      image?.dispose();
      codec?.dispose();
    }
  }

  /// Map any [Color] to its closest named fashion color and closest UI palette dot.
  static DetectedClothingColor mapColor(Color color) {
    final named = _closestEntry(color, _namedColors);
    final palette = _closestEntry(color, SeedData.paletteOptions);
    return DetectedClothingColor(
      exactColor: color,
      colorName: named.key,
      paletteMatch: palette,
    );
  }

  static MapEntry<String, Color> _closestEntry(
    Color target,
    List<MapEntry<String, Color>> options,
  ) {
    var best = options.first;
    var bestDist = double.infinity;
    for (final entry in options) {
      final d = _weightedDistance(target, entry.value);
      if (d < bestDist) {
        bestDist = d;
        best = entry;
      }
    }
    return best;
  }

  /// Perceptually weighted RGB distance (redmean-inspired) for better color matching
  /// across neutral cream, beige, olive, and terracotta shades.
  static double _weightedDistance(Color a, Color b) {
    final r1 = (a.r * 255).round();
    final g1 = (a.g * 255).round();
    final b1 = (a.b * 255).round();
    final r2 = (b.r * 255).round();
    final g2 = (b.g * 255).round();
    final b2 = (b.b * 255).round();

    final dr = r1 - r2;
    final dg = g1 - g2;
    final db = b1 - b2;
    return math.sqrt(2 * dr * dr + 4 * dg * dg + 3 * db * db);
  }
}
