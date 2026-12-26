import 'package:flutter/material.dart';
import '../state/wardrobe_state.dart';
import '../theme/app_theme.dart';
import 'main_shell.dart';

class RegisterScreen extends StatefulWidget {
  final WardrobeState state;
  const RegisterScreen({super.key, required this.state});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();
  final TextEditingController _confirmCtrl = TextEditingController();
  bool _obscure1 = true;
  bool _obscure2 = true;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  void _handleRegister() {
    if (_nameCtrl.text.trim().isNotEmpty || _emailCtrl.text.trim().isNotEmpty) {
      widget.state.updateProfile(
        name: _nameCtrl.text.trim().isEmpty ? widget.state.userName : _nameCtrl.text.trim(),
        email: _emailCtrl.text.trim().isEmpty ? widget.state.userEmail : _emailCtrl.text.trim(),
      );
    }
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => MainShell(state: widget.state)),
      (_) => false,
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
        title: const Text('MyWardrobe'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppColors.screenPadding,
            vertical: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Create Account', style: textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                'Build your calm, organized digital closet in just a moment.',
                style: textTheme.bodyLarge?.copyWith(color: ext.textSecondary),
              ),
              const SizedBox(height: 24),

              Text('Full Name', style: textTheme.labelMedium),
              const SizedBox(height: 6),
              TextField(
                controller: _nameCtrl,
                decoration: InputDecoration(
                  hintText: 'Your full name',
                  prefixIcon: Icon(Icons.person_outline_rounded, color: scheme.secondary, size: 20),
                ),
              ),
              const SizedBox(height: 14),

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
                obscureText: _obscure1,
                decoration: InputDecoration(
                  hintText: 'Create password',
                  prefixIcon: Icon(Icons.lock_outline_rounded, color: scheme.secondary, size: 20),
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => _obscure1 = !_obscure1),
                    icon: Icon(
                      _obscure1 ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                      color: scheme.secondary,
                      size: 20,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              Text('Confirm Password', style: textTheme.labelMedium),
              const SizedBox(height: 6),
              TextField(
                controller: _confirmCtrl,
                obscureText: _obscure2,
                decoration: InputDecoration(
                  hintText: 'Repeat password',
                  prefixIcon: Icon(Icons.lock_outline_rounded, color: scheme.secondary, size: 20),
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => _obscure2 = !_obscure2),
                    icon: Icon(
                      _obscure2 ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                      color: scheme.secondary,
                      size: 20,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: _handleRegister,
                child: const Text('Create Account'),
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Already have an account? ', style: textTheme.bodyMedium),
                  TextButton(
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      minimumSize: const Size(48, 48),
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(
                      'Login',
                      style: textTheme.labelLarge?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
