import 'dart:io';

import 'package:aprobador_gestiones_trabajo/Tasks/data/datasources/task_remote_datasource.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/domain/entities/task.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/domain/repositories/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskRemoteDatasource remoteDatasource;
  final TaskImageDatasource imageDatasource;

  TaskRepositoryImpl({
    required this.remoteDatasource,
    required this.imageDatasource,
  });

  @override
  Future<void> createTask({
    required String name,
    required String description,
    required String image,
    required List<String> tags,
  }) {
    return remoteDatasource.createTask(
      name: name,
      description: description,
      image: image,
      tags: tags,
    );
  }

  @override
  Future<void> deleteTask(String taskId) {
    return remoteDatasource.deleteTask(taskId);
  }

  @override
  Future<void> editTask({
    required String taskId,
    required String name,
    required String description,
    required String image,
    required List<String> tags,
  }) {
    return remoteDatasource.editTask(
      taskId: taskId,
      name: name,
      description: description,
      image: image,
      tags: tags,
    );
  }

  @override
  Future<String> getCurrentUsername() {
    return remoteDatasource.getCurrentUsername();
  }

  @override
  Future<void> updateStatus({
    required String taskId,
    required TaskStatus status,
  }) {
    return remoteDatasource.updateStatus(
      taskId: taskId,
      status: status as dynamic,
    );
  }

  @override
  Future<String> uploadTaskImage(File image) {
    return imageDatasource.uploadTaskImage(image);
  }

  @override
  Stream<List<Task>> watchTask() {
    return remoteDatasource.watchTasks().map(
      (items) => items.map((e) => e.toDomain()).toList(),
    );
  }

  @override
  Stream<Task> watchTaskById(String taskId) {
    return remoteDatasource.watchTaskId(taskId).map((e) => e.toDomain());
  }
}
