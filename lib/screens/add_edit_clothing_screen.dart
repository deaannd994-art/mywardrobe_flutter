import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import '../data/seed_data.dart';
import '../models/clothing_item.dart';
import '../state/wardrobe_state.dart';
import '../theme/app_theme.dart';
import '../utils/color_detector.dart';
import '../widgets/clothing_image_view.dart';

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
  final ImagePicker _picker = ImagePicker();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _descCtrl;
  late ClothingCategory _category;
  late MapEntry<String, Color> _color;
  late String _size;

  String? _localImagePath;
  Uint8List? _localImageBytes;
  String _imageUrl = '';
  bool _isPickingImage = false;

  bool _isDetectingColor = false;
  DetectedClothingColor? _autoDetectedColor;
  bool _colorManuallyOverridden = false;

  bool get _isEditing => widget.existingItem != null;
  bool get _hasSelectedPhoto =>
      (_localImageBytes != null && _localImageBytes!.isNotEmpty) ||
      (_localImagePath != null && _localImagePath!.isNotEmpty) ||
      _imageUrl.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    final it = widget.existingItem;
    _nameCtrl = TextEditingController(text: it?.name ?? '');
    _descCtrl = TextEditingController(text: it?.description ?? '');
    _category = it?.category ?? ClothingCategory.tops;
    _size = it?.size ?? 'M';
    _localImagePath = it?.localImagePath;
    _localImageBytes = it?.localImageBytes;
    _imageUrl = it?.imageUrl ?? '';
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

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _analyzePickedColor(Uint8List bytes) async {
    setState(() {
      _isDetectingColor = true;
      _colorManuallyOverridden = false;
    });
    try {
      final result = await ColorDetector.detectFromBytes(bytes);
      if (!mounted) return;
      if (result != null) {
        setState(() {
          _autoDetectedColor = result;
          _color = result.paletteMatch;
        });
      }
    } catch (_) {
      // Silently keep the currently selected default color on failure.
    } finally {
      if (mounted) {
        setState(() => _isDetectingColor = false);
      }
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    setState(() => _isPickingImage = true);
    try {
      final XFile? picked = await _picker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1200,
      );
      if (picked == null) {
        _showMessage('Photo selection cancelled.');
        return;
      }

      // Read bytes once so color detection works identically on Web & Mobile.
      final bytes = await picked.readAsBytes();
      if (!mounted) return;

      setState(() {
        if (kIsWeb) {
          _localImageBytes = bytes;
          _localImagePath = null;
        } else {
          _localImagePath = picked.path;
          _localImageBytes = null;
        }
        _imageUrl = '';
      });

      // Automatically extract dominant garment color from center region.
      await _analyzePickedColor(bytes);
    } on PlatformException catch (e) {
      final denied = e.code.toLowerCase().contains('denied') ||
          e.code.toLowerCase().contains('permission');
      _showMessage(
        denied
            ? 'Permission denied. Enable camera or gallery access in settings.'
            : 'Could not load photo. Please try again.',
      );
    } catch (_) {
      _showMessage('Unable to access camera or gallery right now.');
    } finally {
      if (mounted) {
        setState(() => _isPickingImage = false);
      }
    }
  }

  void _removePhoto() {
    setState(() {
      _localImagePath = null;
      _localImageBytes = null;
      _imageUrl = '';
      _autoDetectedColor = null;
      _colorManuallyOverridden = false;
    });
    _showMessage('Photo removed.');
  }

  void _showPhotoPickerSheet() {
    final scheme = Theme.of(context).colorScheme;
    final ext = WardrobeThemeExt.of(context);
    final textTheme = Theme.of(context).textTheme;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: ext.border,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  _hasSelectedPhoto ? 'Update Clothing Photo' : 'Add Clothing Photo',
                  style: textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  'Choose a clear photo on a neutral background for best color detection.',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                _PickerOptionTile(
                  icon: Icons.camera_alt_outlined,
                  iconColor: scheme.primary,
                  title: 'Take Photo (Camera)',
                  subtitle: 'Capture a garment directly with your camera',
                  onTap: () {
                    Navigator.of(ctx).pop();
                    _pickImage(ImageSource.camera);
                  },
                ),
                const SizedBox(height: 10),
                _PickerOptionTile(
                  icon: Icons.photo_library_outlined,
                  iconColor: scheme.primary,
                  title: 'Choose from Gallery',
                  subtitle: 'Select an existing photo from your device',
                  onTap: () {
                    Navigator.of(ctx).pop();
                    _pickImage(ImageSource.gallery);
                  },
                ),
                if (_hasSelectedPhoto) ...[
                  const SizedBox(height: 10),
                  _PickerOptionTile(
                    icon: Icons.delete_outline_rounded,
                    iconColor: ext.danger,
                    title: 'Remove Photo',
                    titleColor: ext.danger,
                    subtitle: 'Clear the current image from this item',
                    onTap: () {
                      Navigator.of(ctx).pop();
                      _removePhoto();
                    },
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  void _save() {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      _showMessage('Please enter an item name.');
      return;
    }

    // Use auto-detected exact color & name unless the user manually picked a dot.
    final useDetected = _autoDetectedColor != null && !_colorManuallyOverridden;
    final savedColorName =
        useDetected ? _autoDetectedColor!.colorName : _color.key;
    final savedColor =
        useDetected ? _autoDetectedColor!.exactColor : _color.value;

    final item = ClothingItem(
      id: widget.existingItem?.id ?? 'c${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      category: _category,
      colorName: savedColorName,
      color: savedColor,
      size: _size,
      description: _descCtrl.text.trim().isEmpty
          ? 'Minimalist wardrobe piece in ${savedColorName.toLowerCase()}.'
          : _descCtrl.text.trim(),
      imageUrl: _imageUrl,
      localImagePath: _localImagePath,
      localImageBytes: _localImageBytes,
      isFavorite: widget.existingItem?.isFavorite ?? false,
      addedAt: widget.existingItem?.addedAt ?? DateTime.now(),
    );

    widget.state.saveItem(item);
    Navigator.of(context).pop();
    _showMessage(_isEditing ? 'Item updated.' : 'Added "$name" to wardrobe.');
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ext = WardrobeThemeExt.of(context);
    final textTheme = Theme.of(context).textTheme;
    final showDetectedBadge =
        _autoDetectedColor != null && !_colorManuallyOverridden;
    final activeColorLabel =
        showDetectedBadge ? _autoDetectedColor!.colorName : _color.key;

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
                    // Interactive Photo Upload / Preview Area
                    InkWell(
                      onTap: _isPickingImage ? null : _showPhotoPickerSheet,
                      borderRadius: BorderRadius.circular(18),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        height: 196,
                        decoration: BoxDecoration(
                          color: ext.surfaceAlt,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: _hasSelectedPhoto ? ext.border : scheme.secondary,
                            width: _hasSelectedPhoto ? 1.2 : 1.5,
                          ),
                        ),
                        child: _isPickingImage
                            ? Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CircularProgressIndicator(
                                      strokeWidth: 2.4,
                                      color: scheme.primary,
                                    ),
                                    const SizedBox(height: 12),
                                    Text('Loading photo...', style: textTheme.labelMedium),
                                  ],
                                ),
                              )
                            : _hasSelectedPhoto
                                ? Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      ClothingImageView(
                                        imageUrl: _imageUrl,
                                        localImagePath: _localImagePath,
                                        localImageBytes: _localImageBytes,
                                        fallbackColor: _color.value,
                                        fallbackIcon: _category.fallbackIcon,
                                        borderRadius: 17,
                                        fit: BoxFit.cover,
                                      ),
                                      Positioned(
                                        right: 12,
                                        bottom: 12,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 7,
                                          ),
                                          decoration: BoxDecoration(
                                            color: scheme.surface.withValues(alpha: 0.92),
                                            borderRadius: BorderRadius.circular(999),
                                            border: ext.isDark
                                                ? Border.all(color: ext.border)
                                                : null,
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                Icons.edit_outlined,
                                                size: 14,
                                                color: scheme.primary,
                                              ),
                                              const SizedBox(width: 5),
                                              Text(
                                                'Edit Photo',
                                                style: textTheme.labelSmall?.copyWith(
                                                  color: scheme.onSurface,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                : Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 52,
                                        height: 52,
                                        decoration: BoxDecoration(
                                          color: scheme.surface,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.camera_alt_outlined,
                                          color: scheme.primary,
                                          size: 24,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        'Upload clothing photo',
                                        style: textTheme.titleSmall,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        'Tap to use Camera or Gallery',
                                        style: textTheme.labelSmall,
                                      ),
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
                        Text(activeColorLabel, style: textTheme.labelSmall),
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
                            onTap: () => setState(() {
                              _color = entry;
                              _colorManuallyOverridden = true;
                            }),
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

                    // Minimalist Auto-Detected Color Status Pill
                    if (_isDetectingColor || showDetectedBadge) ...[
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: ext.surfaceAlt,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: scheme.primary.withValues(alpha: 0.35),
                            ),
                          ),
                          child: _isDetectingColor
                              ? Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(
                                      width: 12,
                                      height: 12,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 1.8,
                                        color: scheme.primary,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Detecting color...',
                                      style: textTheme.labelSmall?.copyWith(
                                        color: scheme.onSurface,
                                      ),
                                    ),
                                  ],
                                )
                              : Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 12,
                                      height: 12,
                                      decoration: BoxDecoration(
                                        color: _autoDetectedColor!.exactColor,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: scheme.onSurface.withValues(alpha: 0.25),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Icon(
                                      Icons.auto_awesome_outlined,
                                      size: 13,
                                      color: scheme.primary,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Auto-detected: ${_autoDetectedColor!.colorName}',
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

class _PickerOptionTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final Color? titleColor;
  final String subtitle;
  final VoidCallback onTap;

  const _PickerOptionTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    this.titleColor,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ext = WardrobeThemeExt.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: ext.border),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: ext.surfaceAlt,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 22, color: iconColor),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: textTheme.titleSmall?.copyWith(color: titleColor),
                    ),
                    const SizedBox(height: 1),
                    Text(subtitle, style: textTheme.labelSmall),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
