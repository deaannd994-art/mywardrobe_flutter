import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_wardrobe/main.dart';
import 'package:my_wardrobe/models/clothing_item.dart';
import 'package:my_wardrobe/screens/add_edit_clothing_screen.dart';
import 'package:my_wardrobe/screens/clothing_detail_screen.dart';
import 'package:my_wardrobe/screens/favorites_screen.dart';
import 'package:my_wardrobe/state/wardrobe_state.dart';
import 'package:my_wardrobe/utils/color_detector.dart';
import 'package:my_wardrobe/utils/fengshui_helper.dart';
import 'package:my_wardrobe/widgets/clothing_image_view.dart';

void main() {
  testWidgets('MyWardrobe renders Login and toggles theme', (tester) async {
    await tester.pumpWidget(const MyWardrobeApp());
    await tester.pump();

    expect(find.text('MyWardrobe'), findsOneWidget);
    expect(find.text('Welcome Back!'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.dark_mode_outlined));
    await tester.pump();

    expect(find.byIcon(Icons.light_mode_outlined), findsOneWidget);
  });

  testWidgets('ClothingDetailScreen updates favorite icon reactively', (tester) async {
    final state = WardrobeState();
    final item = state.items.first;
    final initialFav = item.isFavorite;

    await tester.pumpWidget(
      MaterialApp(
        home: ClothingDetailScreen(state: state, itemId: item.id),
      ),
    );
    await tester.pump();

    expect(
      find.byIcon(initialFav ? Icons.favorite_rounded : Icons.favorite_border_rounded),
      findsOneWidget,
    );

    await tester.tap(
      find.byIcon(initialFav ? Icons.favorite_rounded : Icons.favorite_border_rounded),
    );
    await tester.pump();

    expect(
      find.byIcon(!initialFav ? Icons.favorite_rounded : Icons.favorite_border_rounded),
      findsOneWidget,
    );
  });

  testWidgets('FavoritesScreen updates live when item is unfavorited', (tester) async {
    final state = WardrobeState();
    final initialCount = state.favorites.length;
    expect(initialCount, greaterThan(0));

    await tester.pumpWidget(
      MaterialApp(
        home: FavoritesScreen(state: state),
      ),
    );
    await tester.pump();

    expect(find.text('$initialCount saved items'), findsOneWidget);

    // Unfavorite first item directly inside FavoritesScreen
    await tester.tap(find.byIcon(Icons.favorite_rounded).first);
    await tester.pump();

    expect(find.text('${initialCount - 1} saved items'), findsOneWidget);
  });

  test('WardrobeState CRUD and FengShui harmony scoring work accurately', () {
    final state = WardrobeState();
    final before = state.items.length;

    final newItem = ClothingItem(
      id: 'test_item_1',
      name: 'Sage Linen Vest',
      category: ClothingCategory.outerwear,
      colorName: 'Olive Mist',
      color: const Color(0xFF9A9B83),
      size: 'M',
      description: 'Test outerwear item',
      imageUrl: 'https://example.com/vest.jpg',
      addedAt: DateTime.now(),
    );

    state.saveItem(newItem);
    expect(state.items.length, before + 1);
    expect(state.findItemById('test_item_1')?.name, 'Sage Linen Vest');

    state.deleteItem('test_item_1');
    expect(state.items.length, before);
    expect(state.findItemById('test_item_1'), isNull);

    final rec = FengShuiHelper.forDate(DateTime(2026, 12, 26));
    expect(rec.harmonyLabel([]), contains('Select items'));
    expect(rec.harmonyLabel([newItem]), contains('Color Harmony'));
  });

  test('FengShuiHelper returns daily recommendation for every weekday', () {
    for (int day = 1; day <= 7; day++) {
      final rec = FengShuiHelper.forDate(DateTime(2026, 12, day));
      expect(rec.luckyColors.length, 4);
      expect(rec.minimizeColors.length, 2);
      expect(rec.stylingTip.isNotEmpty, true);
    }
  });

  testWidgets('AddEditClothingScreen opens Camera & Gallery bottom sheet', (tester) async {
    final state = WardrobeState();
    await tester.pumpWidget(
      MaterialApp(home: AddEditClothingScreen(state: state)),
    );
    await tester.pump();

    expect(find.text('Upload clothing photo'), findsOneWidget);
    await tester.tap(find.text('Upload clothing photo'));
    await tester.pumpAndSettle();

    expect(find.text('Take Photo (Camera)'), findsOneWidget);
    expect(find.text('Choose from Gallery'), findsOneWidget);
    expect(find.text('Remove Photo'), findsNothing);
  });

  testWidgets('ClothingImageView renders fallback icon when no image source exists', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ClothingImageView(
            imageUrl: '',
            localImageBytes: Uint8List(0),
            fallbackColor: const Color(0xFFE8DDCD),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byIcon(Icons.checkroom), findsOneWidget);
  });

  test('ColorDetector maps colors accurately and handles empty bytes safely', () async {
    expect(ColorDetector.mapColor(const Color(0xFFA66C52)).colorName, 'Terracotta');
    expect(ColorDetector.mapColor(const Color(0xFFF3EDE1)).colorName, 'Cream');
    expect(ColorDetector.mapColor(const Color(0xFF28374D)).colorName, 'Navy');
    expect(ColorDetector.mapColor(const Color(0xFF1F1D1C)).colorName, 'Black');
    expect(ColorDetector.mapColor(const Color(0xFF9A9B83)).colorName, 'Sage');
    expect(await ColorDetector.detectFromBytes(Uint8List(0)), isNull);
  });
}
