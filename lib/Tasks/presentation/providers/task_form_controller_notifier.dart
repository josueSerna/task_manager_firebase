import 'dart:async';
import 'dart:io';

import 'package:aprobador_gestiones_trabajo/Tasks/presentation/providers/task_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final taskControllerProvider =
    AsyncNotifierProvider<TaskFormControllerNotifier, void>(
      TaskFormControllerNotifier.new,
    );

class TaskFormControllerNotifier extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() async {}

  Future<void> submit({
    String? taskId,
    required String name,
    required String description,
    required List<String> tags,
    File? pickedImage,
    String existingImageUrl = '',
  }) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      var finalImageUrl = existingImageUrl;

      if (pickedImage != null) {
        finalImageUrl = await ref
            .read(uploadTaskImageUsecaseProvider)
            .call(pickedImage);
      }

      if (taskId == null) {
        await ref
            .read(createTaskUsecaseProvider)
            .call(
              name: name,
              description: description,
              image: finalImageUrl,
              tags: tags,
            );
      } else {
        await ref
            .read(editTaskUsecaseProvider)
            .call(
              taskId: taskId,
              name: name,
              description: description,
              image: finalImageUrl,
              tags: tags,
            );
      }
    });
  }
}
