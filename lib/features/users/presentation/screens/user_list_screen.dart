import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_test/core/theme/theme_provider.dart';
import '../../data/providers/user_cache_provider.dart';
import 'user_details_screen.dart';

class UserListScreen extends ConsumerWidget {
  const UserListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usersAsync = ref.watch(userCacheProvider);
    final currentTheme = ref.watch(appThemeModeProvider);

    // ✨ LISTEN FOR THEME MUTATIONS ENGINE SIDE-EFFECTS
    ref.listen<ThemeMode>(appThemeModeProvider, (previous, next) {
      if (previous == null) return;

      final message = switch (next) {
        ThemeMode.light => 'Light mode turned on',
        ThemeMode.dark => 'Dark mode turned on',
        ThemeMode.system => 'System default mode restored',
      };

      ScaffoldMessenger.of(context).clearSnackBars();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Directory Database'),
        actions: [
          PopupMenuButton<ThemeMode>(
            initialValue: currentTheme,
            icon: Icon(switch (currentTheme) {
              ThemeMode.light => Icons.wb_sunny_rounded,
              ThemeMode.dark => Icons.nightlight_round,
              ThemeMode.system => Icons.brightness_auto_rounded,
            }),
            onSelected: (ThemeMode mode) {
              ref.read(appThemeModeProvider.notifier).toggleTheme(mode);
              // final message = switch (mode) {
              //   ThemeMode.light => 'Light mode turned on',
              //   ThemeMode.dark => 'Dark mode turned on',
              //   ThemeMode.system => 'System default mode restored',
              // };
              //
              // ScaffoldMessenger.of(context).clearSnackBars();
              //
              // ScaffoldMessenger.of(context).showSnackBar(
              //   SnackBar(
              //     content: Text(
              //       textAlign: TextAlign.center,
              //       message,
              //       style: const TextStyle(fontWeight: FontWeight.w500),
              //     ),
              //   ),
              // );
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: ThemeMode.system,
                child: Row(
                  children: [
                    Icon(Icons.brightness_auto_rounded),
                    SizedBox(width: 8),
                    Text('System Mode'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: ThemeMode.light,
                child: Row(
                  children: [
                    Icon(Icons.wb_sunny_rounded, color: Colors.orange),
                    SizedBox(width: 8),
                    Text('Light Mode'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: ThemeMode.dark,
                child: Row(
                  children: [
                    Icon(Icons.nightlight_round, color: Colors.purple),
                    SizedBox(width: 8),
                    Text('Dark Mode'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(userCacheProvider.notifier).refresh(),
        child: switch (usersAsync) {
          AsyncData(:final value) => ListView.builder(
            itemCount: value.length,
            itemBuilder: (context, index) {
              final user = value[index];
              return ListTile(
                leading: CircleAvatar(child: Text(user.name[0])),
                title: Text(user.name),
                subtitle: Text(user.email),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => UserDetailsScreen(userId: user.id),
                    ),
                  );
                },
              );
            },
          ),
          AsyncError(:final error) => Center(
            child: Text('Failed synchronization: $error'),
          ),
          (_) => const Center(child: CircularProgressIndicator()),
        },
      ),
    );
  }
}
