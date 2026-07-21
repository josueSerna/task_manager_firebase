import 'package:aprobador_gestiones_trabajo/Auth/domain/entities/auth_user.dart';
import 'package:aprobador_gestiones_trabajo/Auth/domain/repositories/auth_repository.dart';

class RegisterUserUsecase {
  final AuthRepository repository;

  RegisterUserUsecase(this.repository);

  Future<AuthUser> call({
    required String email,
    required String password,
    required String username,
  }) {
    return repository.register(
      email: email,
      password: password,
      username: username,
    );
  }
}
