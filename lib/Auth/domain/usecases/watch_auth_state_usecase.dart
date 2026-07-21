import 'package:aprobador_gestiones_trabajo/Auth/domain/entities/auth_user.dart';
import 'package:aprobador_gestiones_trabajo/Auth/domain/repositories/auth_repository.dart';

class WatchAuthStateUsecase {
  final AuthRepository repository;

  WatchAuthStateUsecase(this.repository);

  Stream<AuthUser?> call() {
    return repository.authStateChanges();
  }
}
