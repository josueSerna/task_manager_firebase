import 'package:aprobador_gestiones_trabajo/Auth/domain/repositories/auth_repository.dart';

class SignOutUsecase {
  final AuthRepository repository;

  SignOutUsecase(this.repository);

  Future<void> call() {
    return repository.singOut();
  }
}
