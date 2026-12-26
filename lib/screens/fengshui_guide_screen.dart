import 'package:flutter/material.dart';
import '../state/wardrobe_state.dart';
import '../theme/app_theme.dart';
import '../widgets/wardrobe_widgets.dart';
import 'clothing_detail_screen.dart';

class FengShuiGuideScreen extends StatelessWidget {
  final WardrobeState state;
  final VoidCallback onOpenPlanner;

  const FengShuiGuideScreen({
    super.key,
    required this.state,
    required this.onOpenPlanner,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final scheme = Theme.of(context).colorScheme;
        final ext = WardrobeThemeExt.of(context);
        final textTheme = Theme.of(context).textTheme;
        final rec = state.todayFengShui;
        final matched = state.fengShuiMatchedItems;

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
            ),
            title: const Text("Today's Energy"),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppColors.screenPadding,
                8,
                AppColors.screenPadding,
                24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Hero Element Card
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: editorialCardDecoration(context, radius: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    rec.dayLabel,
                                    style: textTheme.labelMedium
                                        ?.copyWith(color: scheme.secondary),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${rec.element.nameLabel} Element',
                                    style: textTheme.headlineSmall,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: scheme.primary.withValues(alpha: 0.4),
                                  width: 1.25,
                                ),
                              ),
                              child: Center(
                                child: Transform.rotate(
                                  angle: 0.785398,
                                  child: Container(
                                    width: 22,
                                    height: 22,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(
                                        color: scheme.onSurface,
                                        width: 1.4,
                                      ),
                                    ),
                                    child: Center(
                                      child: Container(
                                        width: 6,
                                        height: 6,
                                        decoration: BoxDecoration(
                                          color: scheme.primary,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          rec.fullInsight,
                          style: textTheme.bodyLarge?.copyWith(
                            color: ext.textSecondary,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),

                  // Recommended Color Palette (4 large swatches, overflow-safe)
                  Text('Recommended Color Palette', style: textTheme.titleMedium),
                  const SizedBox(height: 14),
                  Row(
                    children: rec.luckyColors.map((sw) {
                      return Expanded(
                        child: Column(
                          children: [
                            Container(
                              width: 54,
                              height: 54,
                              decoration: BoxDecoration(
                                color: sw.color,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: scheme.onSurface.withValues(alpha: 0.14),
                                  width: 1.25,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 2),
                              child: Text(
                                sw.label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: textTheme.labelSmall?.copyWith(
                                  color: scheme.onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 18),

                  // Colors to Minimize (compact row)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: ext.surfaceAlt.withValues(alpha: ext.isDark ? 0.72 : 0.65),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Colors to Minimize', style: textTheme.labelMedium),
                              const SizedBox(height: 2),
                              Text(
                                'Keep cool or stark tones as subtle accents.',
                                style: textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                        ...rec.minimizeColors.map(
                          (mc) => Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: mc.color,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: scheme.surface.withValues(alpha: 0.9),
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),

                  // Matched from Your Wardrobe
                  Text('Matched from Your Wardrobe', style: textTheme.titleMedium),
                  const SizedBox(height: 12),
                  if (matched.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: editorialCardDecoration(context, radius: 16),
                      child: Text(
                        'No exact color matches yet — add a ${rec.luckyColors.first.label} piece to your closet.',
                        style: textTheme.bodyMedium,
                      ),
                    )
                  else
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.84,
                      ),
                      itemCount: matched.take(4).length,
                      itemBuilder: (context, idx) {
                        final item = matched[idx];
                        return ClothingGridCard(
                          item: item,
                          badgeLabel: 'Best Match',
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
                        );
                      },
                    ),
                  const SizedBox(height: 22),

                  // Bottom CTA
                  ElevatedButton.icon(
                    onPressed: () {
                      state.applyFengShuiToPlanner();
                      Navigator.of(context).pop();
                      onOpenPlanner();
                    },
                    icon: const Icon(Icons.auto_awesome_outlined, size: 18),
                    label: const Text('Build Outfit with These Colors'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
