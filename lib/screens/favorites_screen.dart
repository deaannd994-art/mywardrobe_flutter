import 'package:flutter/material.dart';
import '../state/wardrobe_state.dart';
import '../theme/app_theme.dart';
import '../widgets/wardrobe_widgets.dart';
import 'clothing_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  final WardrobeState state;
  const FavoritesScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final favorites = state.favorites;
        final scheme = Theme.of(context).colorScheme;
        final ext = WardrobeThemeExt.of(context);
        final textTheme = Theme.of(context).textTheme;

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
            ),
            title: Column(
              children: [
                Text('Favorites', style: textTheme.titleLarge),
                Text(
                  '${favorites.length} saved items',
                  style: textTheme.labelSmall,
                ),
              ],
            ),
          ),
          body: SafeArea(
            child: favorites.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 76,
                            height: 76,
                            decoration: BoxDecoration(
                              color: ext.surfaceAlt,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.favorite_border_rounded,
                              size: 32,
                              color: scheme.primary,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text('No favorites yet', style: textTheme.titleLarge),
                          const SizedBox(height: 6),
                          Text(
                            'Tap the heart icon on clothes you love to keep them close for quick outfit building.',
                            textAlign: TextAlign.center,
                            style: textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(AppColors.screenPadding),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.84,
                    ),
                    itemCount: favorites.length,
                    itemBuilder: (context, idx) {
                      final item = favorites[idx];
                      return ClothingGridCard(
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
                      );
                    },
                  ),
          ),
        );
      },
    );
  }
}
