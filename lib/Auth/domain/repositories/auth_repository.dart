import 'package:aprobador_gestiones_trabajo/Auth/domain/entities/auth_user.dart';

abstract class AuthRepository {
  Stream<AuthUser?> authStateChanges();

  Future<AuthUser> singIn({required String email, required String password});

  Future<AuthUser> register({
    required String email,
    required String password,
    required String username,
  });

  Future<void> singOut();
}
