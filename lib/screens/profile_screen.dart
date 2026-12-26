import 'package:flutter/material.dart';
import '../data/seed_data.dart';
import '../state/wardrobe_state.dart';
import '../theme/app_theme.dart';
import '../utils/fengshui_helper.dart';
import '../widgets/wardrobe_widgets.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  final WardrobeState state;
  const ProfileScreen({super.key, required this.state});

  void _openEditProfile(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => _EditProfileDialog(state: state),
    );
  }

  void _openFengShuiPrefs(BuildContext context) {
    FengShuiElement? selected = state.preferredElement;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          final scheme = Theme.of(ctx).colorScheme;
          final ext = WardrobeThemeExt.of(ctx);
          final textTheme = Theme.of(ctx).textTheme;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Feng Shui Preferences', style: textTheme.titleLarge),
                  const SizedBox(height: 6),
                  Text(
                    'Optionally choose a personal element to tailor your daily color palette, or leave on Auto to follow the calendar day.',
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ChoiceChip(
                        label: const Text('Auto (Daily)'),
                        selected: selected == null,
                        onSelected: (_) => setModalState(() => selected = null),
                        selectedColor: scheme.primary,
                        backgroundColor: ext.surfaceAlt,
                        showCheckmark: false,
                        side: BorderSide.none,
                        shape: const StadiumBorder(),
                        labelStyle: textTheme.labelMedium?.copyWith(
                          color: selected == null ? Colors.white : scheme.onSurface,
                        ),
                      ),
                      ...FengShuiElement.values.map((el) {
                        final act = selected == el;
                        return ChoiceChip(
                          label: Text(el.nameLabel),
                          selected: act,
                          onSelected: (_) => setModalState(() => selected = el),
                          selectedColor: scheme.primary,
                          backgroundColor: ext.surfaceAlt,
                          showCheckmark: false,
                          side: BorderSide.none,
                          shape: const StadiumBorder(),
                          labelStyle: textTheme.labelMedium?.copyWith(
                            color: act ? Colors.white : scheme.onSurface,
                          ),
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      state.updateFengShuiPreferences(element: selected);
                      Navigator.of(ctx).pop();
                    },
                    child: const Text('Save Preference'),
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

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppColors.screenPadding,
            28,
            AppColors.screenPadding,
            24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Centered profile header
              Center(
                child: Container(
                  width: 96,
                  height: 96,
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: scheme.surface,
                    border: Border.all(
                      color: ext.isDark ? ext.border : ext.surfaceAlt,
                      width: 2,
                    ),
                  ),
                  child: const EditorialClothingImage(
                    imageUrl: SeedData.userAvatarUrl,
                    fallbackColor: AppColors.lightSurfaceAlt,
                    fallbackIcon: Icons.person_outline_rounded,
                    borderRadius: 999,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                state.userName,
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall,
              ),
              const SizedBox(height: 2),
              Text(
                state.userEmail,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 26),

              // Grouped Settings Card
              Container(
                decoration: editorialCardDecoration(context, radius: 20),
                child: Column(
                  children: [
                    _SettingsTile(
                      icon: Icons.person_outline_rounded,
                      label: 'Edit Profile',
                      onTap: () => _openEditProfile(context),
                    ),
                    Divider(height: 1, indent: 56, color: ext.border),
                    _SettingsTile(
                      icon: Icons.auto_awesome_outlined,
                      iconColor: scheme.primary,
                      label: 'Feng Shui Preferences',
                      trailingText: state.preferredElement?.nameLabel ?? 'Auto',
                      onTap: () => _openFengShuiPrefs(context),
                    ),
                    Divider(height: 1, indent: 56, color: ext.border),

                    // Appearance (Light / Dark Mode Switch)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      child: Row(
                        children: [
                          Icon(
                            state.isDarkMode
                                ? Icons.light_mode_outlined
                                : Icons.dark_mode_outlined,
                            size: 20,
                            color: state.isDarkMode ? scheme.primary : scheme.onSurface,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text('Appearance', style: textTheme.titleSmall),
                          ),
                          Text(
                            state.isDarkMode ? 'Dark' : 'Light',
                            style: textTheme.labelSmall?.copyWith(
                              color: state.isDarkMode ? scheme.primary : scheme.secondary,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Switch.adaptive(
                            value: state.isDarkMode,
                            activeTrackColor: scheme.primary,
                            onChanged: state.setDarkMode,
                          ),
                        ],
                      ),
                    ),
                    Divider(height: 1, indent: 56, color: ext.border),
                    _SettingsTile(
                      icon: Icons.tune_rounded,
                      label: 'Wardrobe Preferences',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Wardrobe preferences opened.')),
                        );
                      },
                    ),
                    Divider(height: 1, indent: 56, color: ext.border),
                    _SettingsTile(
                      icon: Icons.notifications_none_rounded,
                      label: 'Notifications',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Daily outfit reminders enabled.')),
                        );
                      },
                    ),
                    Divider(height: 1, indent: 56, color: ext.border),
                    _SettingsTile(
                      icon: Icons.info_outline_rounded,
                      label: 'About MyWardrobe & Developer',
                      onTap: () {
                        showAboutDialog(
                          context: context,
                          applicationName: 'MyWardrobe',
                          applicationVersion: '1.0.0',
                          children: const [
                            Text(
                              'Personal digital clothing catalog & outfit planner with calm Daily Feng Shui styling guidance. Built with Flutter & Material 3.',
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Outlined Log Out button
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => LoginScreen(state: state)),
                    (_) => false,
                  );
                },
                icon: Icon(Icons.logout_rounded, size: 18, color: scheme.primary),
                label: const Text('Log Out'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EditProfileDialog extends StatefulWidget {
  final WardrobeState state;
  const _EditProfileDialog({required this.state});

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.state.userName);
    _emailCtrl = TextEditingController(text: widget.state.userEmail);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Profile'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Full Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email Address'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            widget.state.updateProfile(
              name: _nameCtrl.text,
              email: _emailCtrl.text,
            );
            Navigator.of(context).pop();
          },
          style: ElevatedButton.styleFrom(minimumSize: const Size(88, 44)),
          child: const Text('Save'),
        ),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color? iconColor;
  final String label;
  final String? trailingText;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    this.iconColor,
    required this.label,
    this.trailingText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 54,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Icon(icon, size: 20, color: iconColor ?? scheme.onSurface),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall,
                ),
              ),
              if (trailingText != null) ...[
                Text(
                  trailingText!,
                  style: textTheme.labelSmall?.copyWith(color: scheme.secondary),
                ),
                const SizedBox(width: 4),
              ],
              Icon(Icons.chevron_right_rounded, size: 20, color: scheme.secondary),
            ],
          ),
        ),
      ),
    );
  }
}
