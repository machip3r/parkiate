import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/providers/providers.dart';

class AuthScreen extends ConsumerWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(flex: 2),
              Text(
                'Welcome to\nPARKIATE',
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      height: 1.1,
                    ),
              ),
              const SizedBox(height: 12),
              Text(
                'Sign in to find and reserve parking in seconds.',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
              ),
              const Spacer(flex: 2),
              _AuthButton(
                label: 'Continue with Google',
                icon: Icons.g_mobiledata,
                onPressed: () => _signIn(ref, context, () =>
                    ref.read(authRepositoryProvider).signInWithGoogle()),
              ),
              const SizedBox(height: 12),
              _AuthButton(
                label: 'Continue with Apple',
                icon: Icons.apple,
                onPressed: () => _signIn(ref, context, () =>
                    ref.read(authRepositoryProvider).signInWithApple()),
              ),
              const SizedBox(height: 12),
              _AuthButton(
                label: 'Continue with Email',
                icon: Icons.email_outlined,
                onPressed: () => _signIn(ref, context, () =>
                    ref.read(authRepositoryProvider).signInWithEmail('user@parkiate.com', 'demo')),
              ),
              const Spacer(flex: 3),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _signIn(WidgetRef ref, BuildContext context, Future<dynamic> Function() signIn) async {
    await signIn();
    if (!context.mounted) return;
    context.go(AppRouter.home);
  }
}

class _AuthButton extends StatelessWidget {
  const _AuthButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        side: const BorderSide(color: AppColors.outline),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 24),
          const SizedBox(width: 12),
          Text(label, style: Theme.of(context).textTheme.labelLarge),
        ],
      ),
    );
  }
}
