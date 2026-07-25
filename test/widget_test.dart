import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_test/main.dart';
import 'package:riverpod_test/core/storage/shared_prefs_provider.dart';
import 'package:riverpod_test/features/users/data/providers/repository_providers.dart';
import 'package:riverpod_test/features/users/domain/entities/user_entity.dart';
import 'package:riverpod_test/features/users/domain/repositories/user_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockUserRepository implements UserRepository {
  @override
  Future<List<UserEntity>> getUsers() async => [];
  @override
  Future<UserEntity> getUserDetails(int id) async => throw UnimplementedError();
}

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharePreferencesProvider.overrideWithValue(prefs),
          userRepositoryProvider.overrideWithValue(MockUserRepository()),
        ],
        child: const MyApp(),
      ),
    );

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
