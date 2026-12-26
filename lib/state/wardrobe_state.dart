import 'package:flutter/material.dart';
import '../data/seed_data.dart';
import '../models/clothing_item.dart';
import '../models/outfit.dart';
import '../utils/fengshui_helper.dart';

/// Lightweight app-wide state controller using ChangeNotifier so adding,
/// editing, deleting, favoriting items, planning outfits, and switching
/// Light/Dark mode all update reactively with zero external state packages.
class WardrobeState extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  String _userName = 'Dea Ananda';
  String _userEmail = 'deaannd994@gmail.com';
  DateTime? _birthDate;
  FengShuiElement? _preferredElement;

  final List<ClothingItem> _items = SeedData.initialClothes();
  final List<Outfit> _outfits = SeedData.initialOutfits();
  bool _matchFengShuiInPlanner = true;
  final Map<ClothingCategory, String?> _activeDraftSlots = {
    ClothingCategory.hijab: 'h1',
    ClothingCategory.tops: 't1',
    ClothingCategory.bottoms: 'b1',
    ClothingCategory.outerwear: null,
    ClothingCategory.shoes: 's1',
    ClothingCategory.accessories: 'a1',
  };

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  String get userName => _userName;
  String get userEmail => _userEmail;
  DateTime? get birthDate => _birthDate;
  FengShuiElement? get preferredElement => _preferredElement;
  List<ClothingItem> get items => List.unmodifiable(_items);
  List<ClothingItem> get favorites =>
      _items.where((i) => i.isFavorite).toList(growable: false);
  List<Outfit> get outfits => List.unmodifiable(_outfits);
  bool get matchFengShuiInPlanner => _matchFengShuiInPlanner;
  Map<ClothingCategory, String?> get draftSlots =>
      Map.unmodifiable(_activeDraftSlots);

  int get categoryCount => _items.map((e) => e.category).toSet().length;

  DailyFengShuiRecommendation get todayFengShui => FengShuiHelper.forDate(
        DateTime.now(),
        preferredElement: _preferredElement,
      );

  List<ClothingItem> get fengShuiMatchedItems =>
      _items.where(todayFengShui.itemMatches).toList(growable: false);

  ClothingItem? findItemById(String? id) {
    if (id == null) return null;
    try {
      return _items.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }

  void toggleTheme() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setDarkMode(bool dark) {
    final target = dark ? ThemeMode.dark : ThemeMode.light;
    if (_themeMode != target) {
      _themeMode = target;
      notifyListeners();
    }
  }

  void updateProfile({required String name, required String email}) {
    _userName = name.trim().isEmpty ? _userName : name.trim();
    _userEmail = email.trim().isEmpty ? _userEmail : email.trim();
    notifyListeners();
  }

  void updateFengShuiPreferences({
    DateTime? birthDate,
    FengShuiElement? element,
  }) {
    _birthDate = birthDate;
    _preferredElement = element;
    notifyListeners();
  }

  void toggleFavorite(String id) {
    final idx = _items.indexWhere((e) => e.id == id);
    if (idx != -1) {
      _items[idx] = _items[idx].copyWith(isFavorite: !_items[idx].isFavorite);
      notifyListeners();
    }
  }

  void saveItem(ClothingItem item) {
    final idx = _items.indexWhere((e) => e.id == item.id);
    if (idx != -1) {
      _items[idx] = item;
    } else {
      _items.insert(0, item);
    }
    notifyListeners();
  }

  void deleteItem(String id) {
    _items.removeWhere((e) => e.id == id);
    _activeDraftSlots.updateAll((k, v) => v == id ? null : v);
    notifyListeners();
  }

  void setMatchFengShuiInPlanner(bool value) {
    _matchFengShuiInPlanner = value;
    notifyListeners();
  }

  void setDraftSlot(ClothingCategory category, String? itemId) {
    _activeDraftSlots[category] = itemId;
    notifyListeners();
  }

  void applyFengShuiToPlanner() {
    _matchFengShuiInPlanner = true;
    final rec = todayFengShui;
    for (final cat in ClothingCategory.values) {
      final matching = _items.where((i) => i.category == cat && rec.itemMatches(i));
      if (matching.isNotEmpty) {
        _activeDraftSlots[cat] = matching.first.id;
      }
    }
    notifyListeners();
  }

  void saveDraftOutfit({required String name, required String occasion}) {
    final outfit = Outfit(
      id: 'o${DateTime.now().millisecondsSinceEpoch}',
      name: name.trim().isEmpty ? 'Untitled Outfit' : name.trim(),
      occasion: occasion,
      slots: Map<ClothingCategory, String?>.from(_activeDraftSlots),
      matchedFengShui: _matchFengShuiInPlanner,
      createdAt: DateTime.now(),
    );
    _outfits.insert(0, outfit);
    notifyListeners();
  }

  void deleteOutfit(String id) {
    _outfits.removeWhere((o) => o.id == id);
    notifyListeners();
  }
}
