import 'package:aprobador_gestiones_trabajo/Auth/presentation/providers/auth_provider.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/data/datasources/task_remote_datasource.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/data/repositories/task_repository_impl.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/domain/entities/task.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/domain/repositories/task_repository.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/domain/usecases/task_usecases.dart';
import 'package:aprobador_gestiones_trabajo/core/providers/firebase_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final taskRemoteDatasourceProvider = Provider<TaskRemoteDatasource>((ref) {
  return TaskRemoteDatasource(
    firestore: ref.watch(firebaseFirestoreProvider),
    auth: ref.watch(firebaseAuthProvider),
  );
});

final taskImageDatasourceProvider = Provider<TaskImageDatasource>((ref) {
  return TaskImageDatasource();
});

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return TaskRepositoryImpl(
    remoteDatasource: ref.watch(taskRemoteDatasourceProvider),
    imageDatasource: ref.watch(taskImageDatasourceProvider),
  );
});

final watchTaskusecaseProvider = Provider<WatchTaskUsecase>((ref) {
  return WatchTaskUsecase(ref.watch(taskRepositoryProvider));
});

final watchTaskByIdUsecaseProvider = Provider<WatchTaskByIdUsecase>((ref) {
  return WatchTaskByIdUsecase(ref.watch(taskRepositoryProvider));
});

final createTaskUsecaseProvider = Provider<CreateTaskUsecase>((ref) {
  return CreateTaskUsecase(ref.watch(taskRepositoryProvider));
});

final editTaskUsecaseProvider = Provider<EditTaskUsecase>((ref) {
  return EditTaskUsecase(ref.watch(taskRepositoryProvider));
});

final updateTaskUsecaseProvider = Provider<UpdateTaskStatusUsecase>((ref) {
  return UpdateTaskStatusUsecase(ref.watch(taskRepositoryProvider));
});

final deleteTaskUsecaseProvider = Provider<DeleteTaskUsecase>((ref) {
  return DeleteTaskUsecase(ref.watch(taskRepositoryProvider));
});

final uploadTaskImageUsecaseProvider = Provider<UploadTaskImageUsecase>((ref) {
  return UploadTaskImageUsecase(ref.watch(taskRepositoryProvider));
});

final getCurrentUsernameUsecaseProvider = Provider<GetCurrentUsernameUsecase>((
  ref,
) {
  return GetCurrentUsernameUsecase(ref.watch(taskRepositoryProvider));
});

final tasksStreamProvider = StreamProvider<List<Task>>((ref) {
  return ref.watch(watchTaskusecaseProvider).call();
});

final taskIdStreamProvider = StreamProvider.family<Task, String>((ref, taskId) {
  return ref.watch(watchTaskByIdUsecaseProvider).call(taskId);
});

final currentUsernameProvider = FutureProvider<String>((ref) {
  return ref.watch(getCurrentUsernameUsecaseProvider).call();
});

final currentUserIdProvider = Provider<String?>((ref) {
  return ref.watch(authStateProvider).asData?.value?.id;
});
