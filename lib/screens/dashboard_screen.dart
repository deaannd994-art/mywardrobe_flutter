import 'package:flutter/material.dart';
import '../data/seed_data.dart';
import '../state/wardrobe_state.dart';
import '../theme/app_theme.dart';
import '../widgets/wardrobe_widgets.dart';
import 'add_edit_clothing_screen.dart';
import 'clothing_detail_screen.dart';
import 'fengshui_guide_screen.dart';

class DashboardScreen extends StatelessWidget {
  final WardrobeState state;
  final ValueChanged<int> onNavigateTab;

  const DashboardScreen({
    super.key,
    required this.state,
    required this.onNavigateTab,
  });

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning,';
    if (hour < 17) return 'Good Afternoon,';
    return 'Good Evening,';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ext = WardrobeThemeExt.of(context);
    final textTheme = Theme.of(context).textTheme;
    final fengShui = state.todayFengShui;
    final recent = state.items.take(5).toList();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppColors.screenPadding,
            16,
            AppColors.screenPadding,
            24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Header
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _greeting(),
                          style: textTheme.labelMedium?.copyWith(color: scheme.secondary),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          state.userName,
                          style: textTheme.headlineSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => onNavigateTab(3),
                    child: Container(
                      width: 48,
                      height: 48,
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: ext.surfaceAlt, width: 2),
                      ),
                      child: const EditorialClothingImage(
                        imageUrl: SeedData.userAvatarUrl,
                        fallbackColor: AppColors.lightSurfaceAlt,
                        fallbackIcon: Icons.person_outline_rounded,
                        borderRadius: 999,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Summary Stats Row
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      value: '${state.items.length}',
                      label: 'Total Clothes',
                      useAltBg: false,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatCard(
                      value: '${state.categoryCount}',
                      label: 'Categories',
                      useAltBg: true,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatCard(
                      value: '${state.outfits.length}',
                      label: 'Saved Outfits',
                      useAltBg: false,
                      accentValue: true,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Quick Actions
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => AddEditClothingScreen(state: state),
                          ),
                        );
                      },
                      icon: const Icon(Icons.add_rounded, size: 18),
                      label: const Text('Add Item'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => onNavigateTab(2),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: scheme.surface,
                        side: BorderSide(color: ext.isDark ? ext.border : ext.surfaceAlt, width: 1.4),
                      ),
                      icon: Icon(Icons.auto_awesome_outlined, size: 17, color: scheme.primary),
                      label: const Text('Plan Outfit'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Today's Feng Shui Vibe Card
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => FengShuiGuideScreen(
                        state: state,
                        onOpenPlanner: () => onNavigateTab(2),
                      ),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: editorialCardDecoration(context, radius: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: ext.surfaceAlt,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.auto_awesome_outlined, size: 13, color: scheme.primary),
                                  const SizedBox(width: 5),
                                  Flexible(
                                    child: Text(
                                      '${fengShui.element.nameLabel} Element · ${fengShui.element.moodTag}',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: textTheme.labelSmall?.copyWith(
                                        color: scheme.onSurface,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Style This Look',
                                style: textTheme.labelSmall?.copyWith(
                                  color: scheme.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 2),
                              Icon(Icons.arrow_forward_rounded, size: 14, color: scheme.primary),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 12,
                        runSpacing: 8,
                        children: fengShui.luckyColors.map((sw) {
                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 18,
                                height: 18,
                                decoration: BoxDecoration(
                                  color: sw.color,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: scheme.onSurface.withValues(alpha: 0.16),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                sw.label.split(' ').last,
                                style: textTheme.labelSmall?.copyWith(
                                  color: scheme.onSurface,
                                  fontSize: 11.5,
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        fengShui.stylingTip,
                        style: textTheme.bodyMedium?.copyWith(height: 1.45),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),

              // Recently Added Carousel
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Recently Added', style: textTheme.titleMedium),
                  TextButton(
                    onPressed: () => onNavigateTab(1),
                    style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                    child: Text(
                      'See All',
                      style: textTheme.labelMedium?.copyWith(color: scheme.primary),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 204,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: recent.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, idx) {
                    final item = recent[idx];
                    return SizedBox(
                      width: 158,
                      child: ClothingGridCard(
                        item: item,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => ClothingDetailScreen(
                                state: state,
                                itemId: item.id,
                              ),
                            ),
                          );
                        },
                        onToggleFavorite: () => state.toggleFavorite(item.id),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final bool useAltBg;
  final bool accentValue;

  const _StatCard({
    required this.value,
    required this.label,
    this.useAltBg = false,
    this.accentValue = false,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ext = WardrobeThemeExt.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: editorialCardDecoration(
        context,
        color: useAltBg ? ext.surfaceAlt : scheme.surface,
        radius: 16,
      ),
      child: Column(
        children: [
          Text(
            value,
            style: textTheme.headlineSmall?.copyWith(
              color: accentValue ? scheme.primary : scheme.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}
