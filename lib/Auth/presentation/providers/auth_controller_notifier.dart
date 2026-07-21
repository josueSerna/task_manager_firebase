import 'dart:async';

import 'package:aprobador_gestiones_trabajo/Auth/presentation/providers/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authControllerProvider =
    AsyncNotifierProvider<AuthControllerNotifier, void>(
      AuthControllerNotifier.new,
    );

class AuthControllerNotifier extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() async {}

  Future<void> register({
    required String email,
    required String password,
    required String username,
  }) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      await ref
          .read(registerUserUsecaseProvider)
          .call(email: email, password: password, username: username);
    });
  }

  Future<void> signIn({required String email, required String password}) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      await ref
          .read(signInUsecaseProvider)
          .call(email: email, password: password);
    });
  }

  Future<void> signOut() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      await ref.read(signOutUsecaseProvider).call();
    });
  }
}
