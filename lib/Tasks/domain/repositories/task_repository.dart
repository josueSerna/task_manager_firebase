import 'dart:io';

import 'package:aprobador_gestiones_trabajo/Tasks/domain/entities/task.dart';

abstract class TaskRepository {
  Stream<List<Task>> watchTask();
  Stream<Task> watchTaskById(String taskId);

  Future<void> createTask({
    required String name,
    required String description,
    required String image,
    required List<String> tags,
  });

  Future<void> editTask({
    required String taskId,
    required String name,
    required String description,
    required String image,
    required List<String> tags,
  });

  Future<void> updateStatus({
    required String taskId,
    required TaskStatus status,
  });

  Future<void> deleteTask(String taskId);
  Future<String> uploadTaskImage(File image);
  Future<String> getCurrentUsername();
}
