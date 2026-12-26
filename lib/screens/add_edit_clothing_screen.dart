import 'package:flutter/material.dart';
import '../data/seed_data.dart';
import '../models/clothing_item.dart';
import '../state/wardrobe_state.dart';
import '../theme/app_theme.dart';

class AddEditClothingScreen extends StatefulWidget {
  final WardrobeState state;
  final ClothingItem? existingItem;

  const AddEditClothingScreen({
    super.key,
    required this.state,
    this.existingItem,
  });

  @override
  State<AddEditClothingScreen> createState() => _AddEditClothingScreenState();
}

class _AddEditClothingScreenState extends State<AddEditClothingScreen> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _descCtrl;
  late ClothingCategory _category;
  late MapEntry<String, Color> _color;
  late String _size;

  bool get _isEditing => widget.existingItem != null;

  @override
  void initState() {
    super.initState();
    final it = widget.existingItem;
    _nameCtrl = TextEditingController(text: it?.name ?? '');
    _descCtrl = TextEditingController(text: it?.description ?? '');
    _category = it?.category ?? ClothingCategory.tops;
    _size = it?.size ?? 'M';
    _color = it != null
        ? SeedData.paletteOptions.firstWhere(
            (e) => e.key.toLowerCase() == it.colorName.toLowerCase(),
            orElse: () => MapEntry(it.colorName, it.color),
          )
        : SeedData.paletteOptions.first;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  void _save() {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter an item name.')),
      );
      return;
    }

    final item = ClothingItem(
      id: widget.existingItem?.id ?? 'c${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      category: _category,
      colorName: _color.key,
      color: _color.value,
      size: _size,
      description: _descCtrl.text.trim().isEmpty
          ? 'Minimalist wardrobe piece in ${_color.key.toLowerCase()}.'
          : _descCtrl.text.trim(),
      imageUrl: widget.existingItem?.imageUrl ?? SeedData.editorialRackUrl,
      isFavorite: widget.existingItem?.isFavorite ?? false,
      addedAt: widget.existingItem?.addedAt ?? DateTime.now(),
    );

    widget.state.saveItem(item);
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(_isEditing ? 'Item updated.' : 'Added "$name" to wardrobe.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ext = WardrobeThemeExt.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
        ),
        title: Text(_isEditing ? 'Edit Clothing' : 'Add Clothing'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Cancel',
              style: textTheme.labelMedium?.copyWith(color: scheme.secondary),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppColors.screenPadding,
                  8,
                  AppColors.screenPadding,
                  20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Upload photo area
                    InkWell(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Camera & gallery picker ready to connect.'),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        height: 156,
                        decoration: BoxDecoration(
                          color: ext.surfaceAlt,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: scheme.secondary,
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: scheme.surface,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.camera_alt_outlined,
                                color: scheme.primary,
                                size: 22,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text('Upload clothing photo', style: textTheme.titleSmall),
                            const SizedBox(height: 2),
                            Text('Camera or Gallery · JPG, PNG', style: textTheme.labelSmall),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    Text('Item Name', style: textTheme.labelMedium),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _nameCtrl,
                      decoration: const InputDecoration(
                        hintText: 'e.g., Classic Cotton Poplin Shirt',
                      ),
                    ),
                    const SizedBox(height: 16),

                    Text('Category', style: textTheme.labelMedium),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: ClothingCategory.values.map((cat) {
                        final active = cat == _category;
                        return ChoiceChip(
                          label: Text(cat.label),
                          selected: active,
                          onSelected: (_) => setState(() => _category = cat),
                          selectedColor: scheme.primary,
                          backgroundColor: ext.surfaceAlt,
                          showCheckmark: false,
                          side: BorderSide.none,
                          shape: const StadiumBorder(),
                          labelStyle: textTheme.labelMedium?.copyWith(
                            color: active ? Colors.white : scheme.onSurface,
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Color', style: textTheme.labelMedium),
                        Text(_color.key, style: textTheme.labelSmall),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: scheme.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: ext.border),
                      ),
                      child: Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        alignment: WrapAlignment.spaceBetween,
                        children: SeedData.paletteOptions.map((entry) {
                          final selected = entry.key == _color.key;
                          return GestureDetector(
                            onTap: () => setState(() => _color = entry),
                            child: Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                color: entry.value,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: selected
                                      ? scheme.primary
                                      : scheme.onSurface.withValues(alpha: 0.2),
                                  width: selected ? 2.5 : 1,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 16),

                    Text('Size', style: textTheme.labelMedium),
                    const SizedBox(height: 8),
                    Row(
                      children: SeedData.sizeOptions.map((sz) {
                        final active = sz == _size;
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: InkWell(
                              onTap: () => setState(() => _size = sz),
                              borderRadius: BorderRadius.circular(999),
                              child: Container(
                                height: 42,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: active ? scheme.onSurface : scheme.surface,
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(
                                    color: active ? scheme.onSurface : ext.border,
                                  ),
                                ),
                                child: Text(
                                  sz,
                                  style: textTheme.labelMedium?.copyWith(
                                    color: active ? scheme.surface : scheme.onSurface,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),

                    Text('Description', style: textTheme.labelMedium),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _descCtrl,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        hintText: 'Fabric, fit, or styling notes...',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Fixed bottom Save Item button
            Container(
              padding: const EdgeInsets.fromLTRB(
                AppColors.screenPadding,
                12,
                AppColors.screenPadding,
                16,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                border: Border(top: BorderSide(color: ext.border)),
              ),
              child: ElevatedButton(
                onPressed: _save,
                child: const Text('Save Item'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
