import 'dart:io';

import 'package:aprobador_gestiones_trabajo/Tasks/domain/entities/task.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/domain/repositories/task_repository.dart';

class WatchTaskUsecase {
  final TaskRepository repository;

  WatchTaskUsecase(this.repository);

  Stream<List<Task>> call() => repository.watchTask();
}

class WatchTaskByIdUsecase {
  final TaskRepository repository;

  WatchTaskByIdUsecase(this.repository);

  Stream<Task> call(String taskId) => repository.watchTaskById(taskId);
}

class CreateTaskUsecase {
  final TaskRepository repository;

  CreateTaskUsecase(this.repository);

  Future<void> call({
    required String name,
    required String description,
    required String image,
    required List<String> tags,
  }) {
    return repository.createTask(
      name: name,
      description: description,
      image: image,
      tags: tags,
    );
  }
}

class EditTaskUsecase {
  final TaskRepository repository;
  EditTaskUsecase(this.repository);

  Future<void> call({
    required String taskId,
    required String name,
    required String description,
    required String image,
    required List<String> tags,
  }) {
    return repository.editTask(
      taskId: taskId,
      name: name,
      description: description,
      image: image,
      tags: tags,
    );
  }
}

class UpdateTaskStatusUsecase {
  final TaskRepository repository;
  UpdateTaskStatusUsecase(this.repository);

  Future<void> call({required String taskId, required TaskStatus status}) {
    return repository.updateStatus(taskId: taskId, status: status);
  }
}

class DeleteTaskUsecase {
  final TaskRepository repository;
  DeleteTaskUsecase(this.repository);

  Future<void> call(String taskId) => repository.deleteTask(taskId);
}

class UploadTaskImageUsecase {
  final TaskRepository repository;
  UploadTaskImageUsecase(this.repository);

  Future<String> call(File image) => repository.uploadTaskImage(image);
}

class GetCurrentUsernameUsecase {
  final TaskRepository repository;
  GetCurrentUsernameUsecase(this.repository);

  Future<String> call() => repository.getCurrentUsername();
}
