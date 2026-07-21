import 'dart:async';

import 'package:aprobador_gestiones_trabajo/Tasks/domain/entities/task.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/presentation/providers/task_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final taskActionControllerProvider =
    AsyncNotifierProvider<TaskControllerNotifier, void>(
      TaskControllerNotifier.new,
    );

class TaskControllerNotifier extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() async {}

  Future<void> updateStatus({
    required String taskId,
    required TaskStatus status,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref
          .read(updateTaskUsecaseProvider)
          .call(taskId: taskId, status: status);
    });
  }

  Future<void> deleteTask(String taskId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(deleteTaskUsecaseProvider).call(taskId);
    });
  }
}
