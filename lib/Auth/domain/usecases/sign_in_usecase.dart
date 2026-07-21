import 'package:aprobador_gestiones_trabajo/Auth/domain/entities/auth_user.dart';
import 'package:aprobador_gestiones_trabajo/Auth/domain/repositories/auth_repository.dart';

class SignInUsecase {
  final AuthRepository repository;

  SignInUsecase(this.repository);

  Future<AuthUser> call({required String email, required String password}) {
    return repository.singIn(email: email, password: password);
  }
}
