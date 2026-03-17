import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/providers/providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: FutureBuilder(
        future: ref.read(currentDriverProvider.future),
        builder: (context, snapshot) {
          final driver = snapshot.data;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (driver != null) ...[
                ListTile(
                  leading: CircleAvatar(child: Text(driver.name.isNotEmpty ? driver.name[0].toUpperCase() : '?')),
                  title: Text(driver.name),
                  subtitle: Text(driver.email),
                ),
                const Divider(),
              ],
              _SectionTitle(title: 'Account'),
              ListTile(
                leading: const Icon(Icons.payment_outlined),
                title: const Text('Payment methods'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: const Text('Driver info'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
              _SectionTitle(title: 'Preferences'),
              ListTile(
                leading: const Icon(Icons.notifications_outlined),
                title: const Text('Notifications'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
              const SizedBox(height: 8),
              _ThemeModeTile(),
              _SectionTitle(title: 'Support'),
              ListTile(
                leading: const Icon(Icons.help_outline),
                title: const Text('Help & support'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
              const SizedBox(height: 24),
              OutlinedButton(
                onPressed: () async {
                  await ref.read(authRepositoryProvider).signOut();
                  if (!context.mounted) return;
                  context.go(AppRouter.auth);
                },
                style: OutlinedButton.styleFrom(foregroundColor: AppColors.error),
                child: const Text('Log out'),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(color: AppColors.onSurfaceVariant),
      ),
    );
  }
}

class _ThemeModeTile extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    final notifier = ref.read(themeModeProvider.notifier);

    String subtitle;
    bool switchValue;
    switch (mode) {
      case ThemeMode.system:
        subtitle = 'Follow device theme';
        // use current platform brightness just for the switch visual
        final brightness = MediaQuery.of(context).platformBrightness;
        switchValue = brightness == Brightness.dark;
        break;
      case ThemeMode.dark:
        subtitle = 'Dark mode on';
        switchValue = true;
        break;
      case ThemeMode.light:
        subtitle = 'Dark mode off';
        switchValue = false;
        break;
    }

    return ListTile(
      leading: const Icon(Icons.dark_mode_outlined),
      title: const Text('Dark mode'),
      subtitle: Text(subtitle),
      trailing: Switch.adaptive(
        value: switchValue,
        onChanged: (value) {
          if (value) {
            notifier.setThemeMode(ThemeMode.dark);
          } else {
            notifier.setThemeMode(ThemeMode.light);
          }
        },
      ),
      onTap: () {
        // Cycle through system -> dark -> light -> system
        switch (mode) {
          case ThemeMode.system:
            notifier.setThemeMode(ThemeMode.dark);
            break;
          case ThemeMode.dark:
            notifier.setThemeMode(ThemeMode.light);
            break;
          case ThemeMode.light:
            notifier.setThemeMode(ThemeMode.system);
            break;
        }
      },
    );
  }
}
