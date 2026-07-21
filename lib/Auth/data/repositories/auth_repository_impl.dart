import 'package:aprobador_gestiones_trabajo/Auth/data/datasources/firebase_auth_datasource.dart';
import 'package:aprobador_gestiones_trabajo/Auth/domain/entities/auth_user.dart';
import 'package:aprobador_gestiones_trabajo/Auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDatasource datasource;

  AuthRepositoryImpl(this.datasource);

  @override
  Stream<AuthUser?> authStateChanges() {
    return datasource.authStateChanges();
  }

  @override
  Future<AuthUser> singIn({required String email, required String password}) {
    return datasource.signIn(email: email, password: password);
  }

  @override
  Future<AuthUser> register({
    required String email,
    required String password,
    required String username,
  }) {
    return datasource.register(
      email: email,
      password: password,
      username: username,
    );
  }

  @override
  Future<void> singOut() {
    return datasource.signOut();
  }
}
