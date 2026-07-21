import 'package:aprobador_gestiones_trabajo/Auth/data/datasources/firebase_auth_datasource.dart';
import 'package:aprobador_gestiones_trabajo/Auth/data/repositories/auth_repository_impl.dart';
import 'package:aprobador_gestiones_trabajo/Auth/domain/entities/auth_user.dart';
import 'package:aprobador_gestiones_trabajo/Auth/domain/repositories/auth_repository.dart';
import 'package:aprobador_gestiones_trabajo/Auth/domain/usecases/register_user_usecase.dart';
import 'package:aprobador_gestiones_trabajo/Auth/domain/usecases/sign_in_usecase.dart';
import 'package:aprobador_gestiones_trabajo/Auth/domain/usecases/sign_out_usecase.dart';
import 'package:aprobador_gestiones_trabajo/Auth/domain/usecases/watch_auth_state_usecase.dart';
import 'package:aprobador_gestiones_trabajo/core/providers/firebase_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authDataSourceProvider = Provider<FirebaseAuthDatasource>((ref) {
  return FirebaseAuthDatasource(
    firebaseAuth: ref.watch(firebaseAuthProvider),
    firestore: ref.watch(firebaseFirestoreProvider),
  );
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(ref.watch(authDataSourceProvider));
});

final registerUserUsecaseProvider = Provider<RegisterUserUsecase>((ref) {
  return RegisterUserUsecase(ref.watch(authRepositoryProvider));
});

final signInUsecaseProvider = Provider<SignInUsecase>((ref) {
  return SignInUsecase(ref.watch(authRepositoryProvider));
});

final watchAuthStateUsecaseProvider = Provider<WatchAuthStateUsecase>((ref) {
  return WatchAuthStateUsecase(ref.watch(authRepositoryProvider));
});

final authStateProvider = StreamProvider<AuthUser?>((ref) {
  return ref.watch(watchAuthStateUsecaseProvider).call();
});

final signOutUsecaseProvider = Provider<SignOutUsecase>((ref) {
  return SignOutUsecase(ref.watch(authRepositoryProvider));
});
