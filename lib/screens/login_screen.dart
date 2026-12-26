import 'package:flutter/material.dart';
import '../data/seed_data.dart';
import '../state/wardrobe_state.dart';
import '../theme/app_theme.dart';
import '../widgets/wardrobe_widgets.dart';
import 'main_shell.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  final WardrobeState state;
  const LoginScreen({super.key, required this.state});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController _emailCtrl;
  final TextEditingController _passwordCtrl = TextEditingController(text: '••••••••••');
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _emailCtrl = TextEditingController(text: widget.state.userEmail);
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _handleLogin() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => MainShell(state: widget.state)),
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
          padding: const EdgeInsets.symmetric(
            horizontal: AppColors.screenPadding,
            vertical: 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Centered wordmark + subtle Light/Dark toggle top-right
              SizedBox(
                height: 48,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Text(
                      'MyWardrobe',
                      style: textTheme.headlineMedium?.copyWith(fontSize: 23),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ThemeToggleIconButton(
                        isDark: widget.state.isDarkMode,
                        onPressed: widget.state.toggleTheme,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Editorial fashion rack photograph
              Container(
                height: 204,
                decoration: editorialCardDecoration(context, radius: 20),
                child: const EditorialClothingImage(
                  imageUrl: SeedData.editorialRackUrl,
                  fallbackColor: AppColors.lightSurfaceAlt,
                  fallbackIcon: Icons.checkroom_outlined,
                  borderRadius: 20,
                ),
              ),
              const SizedBox(height: 24),

              Text('Welcome Back!', style: textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                'Sign in to manage your wardrobe and discover your personal style.',
                style: textTheme.bodyLarge?.copyWith(color: ext.textSecondary),
              ),
              const SizedBox(height: 20),

              Text('Email Address', style: textTheme.labelMedium),
              const SizedBox(height: 6),
              TextField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'name@example.com',
                  prefixIcon: Icon(Icons.mail_outline_rounded, color: scheme.secondary, size: 20),
                ),
              ),
              const SizedBox(height: 14),

              Text('Password', style: textTheme.labelMedium),
              const SizedBox(height: 6),
              TextField(
                controller: _passwordCtrl,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  hintText: 'Enter your password',
                  prefixIcon: Icon(Icons.lock_outline_rounded, color: scheme.secondary, size: 20),
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                    icon: Icon(
                      _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                      color: scheme.secondary,
                      size: 20,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Password reset link sent to your email.')),
                    );
                  },
                  child: Text(
                    'Forgot Password?',
                    style: textTheme.labelMedium?.copyWith(color: scheme.primary),
                  ),
                ),
              ),
              const SizedBox(height: 8),

              ElevatedButton(
                onPressed: _handleLogin,
                child: const Text('Login'),
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account? ", style: textTheme.bodyMedium),
                  TextButton(
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      minimumSize: const Size(48, 48),
                    ),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => RegisterScreen(state: widget.state),
                        ),
                      );
                    },
                    child: Text(
                      'Register',
                      style: textTheme.labelLarge?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  'MYWARDROBE · PERSONAL FASHION ORGANIZER',
                  style: textTheme.labelSmall?.copyWith(
                    fontSize: 10,
                    letterSpacing: 1.2,
                    color: scheme.secondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
