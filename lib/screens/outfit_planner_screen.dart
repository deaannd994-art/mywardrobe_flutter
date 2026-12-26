import 'package:flutter/material.dart';
import '../data/seed_data.dart';
import '../models/clothing_item.dart';
import '../state/wardrobe_state.dart';
import '../theme/app_theme.dart';
import '../widgets/wardrobe_widgets.dart';

class OutfitPlannerScreen extends StatefulWidget {
  final WardrobeState state;
  const OutfitPlannerScreen({super.key, required this.state});

  @override
  State<OutfitPlannerScreen> createState() => _OutfitPlannerScreenState();
}

class _OutfitPlannerScreenState extends State<OutfitPlannerScreen> {
  final TextEditingController _nameCtrl =
      TextEditingController(text: 'Campus Minimalist Look');
  String _occasion = 'Campus';

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  void _openSlotPicker(ClothingCategory category) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => ListenableBuilder(
        listenable: widget.state,
        builder: (ctx, _) {
          final fengShui = widget.state.todayFengShui;
          final candidates = widget.state.items
              .where((i) => i.category == category)
              .toList()
            ..sort((a, b) {
              if (!widget.state.matchFengShuiInPlanner) return 0;
              final am = fengShui.itemMatches(a) ? 0 : 1;
              final bm = fengShui.itemMatches(b) ? 0 : 1;
              return am.compareTo(bm);
            });
          final textTheme = Theme.of(ctx).textTheme;
          final scheme = Theme.of(ctx).colorScheme;

          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Select ${category.label}', style: textTheme.titleLarge),
                      IconButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (candidates.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 28),
                      child: Center(
                        child: Text(
                          'No items in ${category.label} yet.',
                          style: textTheme.bodyMedium,
                        ),
                      ),
                    )
                  else
                    Flexible(
                      child: GridView.builder(
                        shrinkWrap: true,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.9,
                        ),
                        itemCount: candidates.length,
                        itemBuilder: (_, idx) {
                          final item = candidates[idx];
                          final matches = widget.state.matchFengShuiInPlanner &&
                              fengShui.itemMatches(item);
                          return ClothingGridCard(
                            item: item,
                            badgeLabel: matches ? 'Best Match' : null,
                            onTap: () {
                              widget.state.setDraftSlot(category, item.id);
                              Navigator.of(ctx).pop();
                            },
                            onToggleFavorite: () =>
                                widget.state.toggleFavorite(item.id),
                          );
                        },
                      ),
                    ),
                  const SizedBox(height: 8),
                  if (widget.state.draftSlots[category] != null)
                    TextButton.icon(
                      onPressed: () {
                        widget.state.setDraftSlot(category, null);
                        Navigator.of(ctx).pop();
                      },
                      icon: Icon(Icons.remove_circle_outline, color: scheme.secondary),
                      label: Text(
                        'Clear ${category.label} slot',
                        style: textTheme.labelMedium?.copyWith(color: scheme.secondary),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _openSavedOutfits() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => ListenableBuilder(
        listenable: widget.state,
        builder: (ctx, _) {
          final textTheme = Theme.of(ctx).textTheme;
          final ext = WardrobeThemeExt.of(ctx);
          final scheme = Theme.of(ctx).colorScheme;
          final outfits = widget.state.outfits;

          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Saved Outfits (${outfits.length})', style: textTheme.titleLarge),
                      IconButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (outfits.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 28),
                      child: Center(
                        child: Text(
                          'No saved outfits yet. Build and save one below.',
                          style: textTheme.bodyMedium,
                        ),
                      ),
                    )
                  else
                    Flexible(
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: outfits.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (_, idx) {
                          final o = outfits[idx];
                          return Container(
                            padding: const EdgeInsets.all(14),
                            decoration: editorialCardDecoration(ctx, radius: 14),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(o.name, style: textTheme.titleSmall),
                                      const SizedBox(height: 2),
                                      Text(
                                        '${o.occasion} · ${o.filledSlotCount} pieces${o.matchedFengShui ? ' · Feng Shui' : ''}',
                                        style: textTheme.labelSmall,
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: ext.surfaceAlt,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    o.occasion,
                                    style: textTheme.labelSmall?.copyWith(
                                      color: scheme.onSurface,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    widget.state.deleteOutfit(o.id);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('Deleted "${o.name}".')),
                                    );
                                  },
                                  icon: Icon(
                                    Icons.delete_outline_rounded,
                                    size: 18,
                                    color: scheme.secondary,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ext = WardrobeThemeExt.of(context);
    final textTheme = Theme.of(context).textTheme;
    final fengShui = widget.state.todayFengShui;
    final selectedItems = widget.state.draftSlots.values
        .map(widget.state.findItemById)
        .whereType<ClothingItem>()
        .toList();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppColors.screenPadding,
                16,
                AppColors.screenPadding,
                12,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Outfit Planner',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.headlineSmall,
                    ),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: _openSavedOutfits,
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: ext.surfaceAlt,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.bookmark_border_rounded, size: 14, color: scheme.onSurface),
                          const SizedBox(width: 5),
                          Text(
                            'Saved Outfits',
                            style: textTheme.labelSmall?.copyWith(
                              color: scheme.onSurface,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppColors.screenPadding,
                  0,
                  AppColors.screenPadding,
                  20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Match Today's Feng Shui toggle chip
                    InkWell(
                      onTap: () => widget.state.setMatchFengShuiInPlanner(
                        !widget.state.matchFengShuiInPlanner,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: scheme.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: widget.state.matchFengShuiInPlanner
                                ? scheme.primary
                                : ext.border,
                            width: 1.25,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.auto_awesome_outlined,
                              size: 16,
                              color: widget.state.matchFengShuiInPlanner
                                  ? scheme.primary
                                  : scheme.secondary,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                "Match Today's Feng Shui",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.labelMedium,
                              ),
                            ),
                            if (widget.state.matchFengShuiInPlanner) ...[
                              ...fengShui.luckyColors.take(3).map(
                                    (sw) => Padding(
                                      padding: const EdgeInsets.only(right: 4),
                                      child: Container(
                                        width: 13,
                                        height: 13,
                                        decoration: BoxDecoration(
                                          color: sw.color,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: scheme.onSurface.withValues(alpha: 0.16),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              const SizedBox(width: 4),
                            ],
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: widget.state.matchFengShuiInPlanner
                                    ? scheme.primary
                                    : ext.surfaceAlt,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                widget.state.matchFengShuiInPlanner ? 'ON' : 'OFF',
                                style: textTheme.labelSmall?.copyWith(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: widget.state.matchFengShuiInPlanner
                                      ? Colors.white
                                      : scheme.onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // 5 Modular Selectable Slots
                    ...ClothingCategory.values.map((cat) {
                      final selected = widget.state.findItemById(widget.state.draftSlots[cat]);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: selected != null
                            ? InkWell(
                                onTap: () => _openSlotPicker(cat),
                                borderRadius: BorderRadius.circular(16),
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: editorialCardDecoration(context, radius: 16),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 52,
                                        height: 52,
                                        child: EditorialClothingImage(
                                          imageUrl: selected.imageUrl,
                                          fallbackColor: selected.color,
                                          fallbackIcon: cat.fallbackIcon,
                                          borderRadius: 10,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              cat.label.toUpperCase(),
                                              style: textTheme.labelSmall?.copyWith(
                                                fontSize: 10,
                                                letterSpacing: 0.6,
                                                color: scheme.secondary,
                                              ),
                                            ),
                                            Text(
                                              selected.name,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: textTheme.titleSmall,
                                            ),
                                            Text(
                                              '${selected.colorName} · ${selected.size}',
                                              style: textTheme.labelSmall,
                                            ),
                                          ],
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () =>
                                            widget.state.setDraftSlot(cat, null),
                                        icon: Icon(
                                          Icons.close_rounded,
                                          size: 18,
                                          color: scheme.secondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            : InkWell(
                                onTap: () => _openSlotPicker(cat),
                                borderRadius: BorderRadius.circular(16),
                                child: Container(
                                  height: 60,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: ext.surfaceAlt.withValues(alpha: ext.isDark ? 0.6 : 0.72),
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: scheme.secondary.withValues(alpha: 0.65),
                                      width: 1.25,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.add_rounded, size: 18, color: scheme.primary),
                                      const SizedBox(width: 6),
                                      Text(
                                        'Select ${cat.label}',
                                        style: textTheme.labelLarge?.copyWith(fontSize: 13),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                      );
                    }),
                    const SizedBox(height: 6),

                    // Subtle Harmony Badge
                    if (widget.state.matchFengShuiInPlanner)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: ext.olivePill,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.check_rounded,
                                      size: 13,
                                      color: ext.isDark
                                          ? scheme.onSurface
                                          : const Color(0xFF5C6149),
                                    ),
                                    const SizedBox(width: 5),
                                    Flexible(
                                      child: Text(
                                        fengShui.harmonyLabel(selectedItems),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: textTheme.labelSmall?.copyWith(
                                          color: scheme.onSurface,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${selectedItems.length}/5 slots',
                              style: textTheme.labelSmall?.copyWith(color: scheme.secondary),
                            ),
                          ],
                        ),
                      ),

                    // Outfit Name & Occasion
                    Text('Outfit Name', style: textTheme.labelMedium),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _nameCtrl,
                      decoration: InputDecoration(
                        hintText: 'Name your outfit',
                        prefixIcon: Icon(
                          Icons.auto_awesome_outlined,
                          color: scheme.secondary,
                          size: 18,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      children: SeedData.occasionOptions.map((occ) {
                        final active = occ == _occasion;
                        return ChoiceChip(
                          label: Text(occ),
                          selected: active,
                          onSelected: (_) => setState(() => _occasion = occ),
                          selectedColor: scheme.primary,
                          backgroundColor: ext.surfaceAlt,
                          showCheckmark: false,
                          side: BorderSide.none,
                          shape: const StadiumBorder(),
                          labelStyle: textTheme.labelSmall?.copyWith(
                            color: active ? Colors.white : scheme.onSurface,
                            fontSize: 12,
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 18),

                    ElevatedButton(
                      onPressed: () {
                        if (selectedItems.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Select at least one clothing item first.'),
                            ),
                          );
                          return;
                        }
                        widget.state.saveDraftOutfit(
                          name: _nameCtrl.text,
                          occasion: _occasion,
                        );
                        final displayName = _nameCtrl.text.trim().isEmpty
                            ? 'Untitled Outfit'
                            : _nameCtrl.text.trim();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Saved "$displayName" to outfits.'),
                          ),
                        );
                      },
                      child: const Text('Save Outfit'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
