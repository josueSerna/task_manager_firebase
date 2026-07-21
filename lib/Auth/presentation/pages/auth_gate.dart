import 'package:aprobador_gestiones_trabajo/Auth/presentation/pages/login_screen.dart';
import 'package:aprobador_gestiones_trabajo/Auth/presentation/providers/auth_provider.dart';
import 'package:aprobador_gestiones_trabajo/home/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    return authState.when(
      data: (user) {
        if (user == null) {
          return const LoginScreen();
        }
        return const HomeScreen();
      },
      error: (_, __) => const Scaffold(
        body: Center(child: Text('Error al cargar la sesión')),
      ),
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
    );
  }
}
