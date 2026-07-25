import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_test/core/constants/text_constants.dart';
import '../../data/providers/user_details_provider.dart';

class UserDetailsScreen extends ConsumerWidget {
  final int userId;
  const UserDetailsScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userDetailsAsync = ref.watch(fetchUserDetailsProvider(userId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Summary'),
      ),
      body: switch (userDetailsAsync) {
        AsyncData(:final value) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(radius: 40, child: Text(value.name[0])),
                const SizedBox(height: 16),
                Text(
                  value.name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  value.email,
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          ),
        AsyncError(:final error) => Center(
            child: Text('Failed loading: $error'),
          ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}
