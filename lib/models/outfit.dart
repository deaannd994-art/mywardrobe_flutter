import 'clothing_item.dart';

class Outfit {
  final String id;
  final String name;
  final String occasion;
  final Map<ClothingCategory, String?> slots;
  final bool matchedFengShui;
  final DateTime createdAt;

  const Outfit({
    required this.id,
    required this.name,
    required this.occasion,
    required this.slots,
    this.matchedFengShui = false,
    required this.createdAt,
  });

  int get filledSlotCount =>
      slots.values.where((id) => id != null && id.isNotEmpty).length;

  Outfit copyWith({
    String? id,
    String? name,
    String? occasion,
    Map<ClothingCategory, String?>? slots,
    bool? matchedFengShui,
    DateTime? createdAt,
  }) {
    return Outfit(
      id: id ?? this.id,
      name: name ?? this.name,
      occasion: occasion ?? this.occasion,
      slots: slots ?? Map<ClothingCategory, String?>.from(this.slots),
      matchedFengShui: matchedFengShui ?? this.matchedFengShui,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
