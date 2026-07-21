import 'package:aprobador_gestiones_trabajo/Tasks/domain/entities/task.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/presentation/mappers/task_ui_mapper.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/presentation/providers/task_controller_notifier.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/presentation/providers/task_providers.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/presentation/screens/create_task_screen.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/presentation/widgets/task_action_button.dart';
import 'package:aprobador_gestiones_trabajo/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DetailsScreen extends ConsumerWidget {
  final String taskId;

  const DetailsScreen({super.key, required this.taskId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final taskAsync = ref.watch(taskIdStreamProvider(taskId));
    final currentUid = ref.watch(currentUserIdProvider);
    final actionState = ref.watch(taskActionControllerProvider);

    ref.listen<AsyncValue<void>>(taskActionControllerProvider, (
      previous,
      next,
    ) {
      next.whenOrNull(
        error: (error, _) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(_readableError(error))));
        },
      );
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'TaskFlow',
          style: TextStyle(
            fontSize: 25,
            color: primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: taskAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
        data: (task) {
          final isCreator =
              task.createdBy.isEmpty || currentUid == task.createdBy;
          final isBusy = actionState.isLoading;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Hero(
                    tag: task.id,
                    child: task.image.isNotEmpty
                        ? Image.network(
                            task.image,
                            width: double.infinity,
                            height: 200,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                const _DetailPlaceholder(),
                          )
                        : const _DetailPlaceholder(),
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  task.name,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Creado por ${task.createdByUsername}',
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Chip(
                      label: Text(task.status.value),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                      side: BorderSide.none,
                      backgroundColor: task.status.color,
                      labelStyle: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Icon(task.status.icon),
                    const SizedBox(width: 4),
                    Text(task.status.hint),
                  ],
                ),
                const SizedBox(height: 12),
                if (task.tags.isNotEmpty)
                  Wrap(
                    spacing: 6,
                    children: task.tags
                        .map(
                          (tag) => Chip(
                            label: Text(tag),
                            backgroundColor: primaryColor.withValues(
                              alpha: 0.1,
                            ),
                            labelStyle: TextStyle(
                              color: primaryColor,
                              fontSize: 12,
                            ),
                            side: BorderSide.none,
                            padding: EdgeInsets.zero,
                          ),
                        )
                        .toList(),
                  ),
                const SizedBox(height: 16),
                if (task.description.isNotEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      task.description,
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                const SizedBox(height: 24),
                if (task.status == TaskStatus.pending)
                  TaskActionButton(
                    label: 'Iniciar tarea',
                    icon: Icons.play_arrow_rounded,
                    color: Colors.blue,
                    onPressed: isBusy
                        ? () {}
                        : () {
                            ref
                                .read(taskActionControllerProvider.notifier)
                                .updateStatus(
                                  taskId: task.id,
                                  status: TaskStatus.inProgress,
                                );
                          },
                  ),
                if (isCreator && task.status == TaskStatus.inProgress) ...[
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TaskActionButton(
                          label: 'Aprobar',
                          icon: Icons.verified,
                          color: Colors.green,
                          onPressed: isBusy
                              ? () {}
                              : () {
                                  ref
                                      .read(
                                        taskActionControllerProvider.notifier,
                                      )
                                      .updateStatus(
                                        taskId: task.id,
                                        status: TaskStatus.approved,
                                      );
                                },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TaskActionButton(
                          label: 'Rechazar',
                          icon: Icons.cancel_outlined,
                          color: Colors.orange,
                          onPressed: isBusy
                              ? () {}
                              : () {
                                  ref
                                      .read(
                                        taskActionControllerProvider.notifier,
                                      )
                                      .updateStatus(
                                        taskId: task.id,
                                        status: TaskStatus.notFulfilled,
                                      );
                                },
                        ),
                      ),
                    ],
                  ),
                ],
                if (isCreator && task.status == TaskStatus.notFulfilled) ...[
                  const SizedBox(height: 10),
                  TaskActionButton(
                    label: 'Reabrir tarea',
                    icon: Icons.refresh,
                    color: Colors.grey.shade700,
                    onPressed: isBusy
                        ? () {}
                        : () {
                            ref
                                .read(taskActionControllerProvider.notifier)
                                .updateStatus(
                                  taskId: task.id,
                                  status: TaskStatus.pending,
                                );
                          },
                  ),
                ],
                if (isCreator) ...[
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 10),
                  if (task.status == TaskStatus.approved)
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => _confirmDelete(context, ref, task.id),
                        icon: const Icon(Icons.delete_outline),
                        label: const Text('Eliminar'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                          padding: const EdgeInsets.all(12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    )
                  else
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CreateTaskScreen(task: task),
                              ),
                            ),
                            icon: const Icon(Icons.edit_outlined),
                            label: const Text('Editar'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: primaryColor,
                              side: BorderSide(color: primaryColor),
                              padding: const EdgeInsets.all(12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () =>
                                _confirmDelete(context, ref, task.id),
                            icon: const Icon(Icons.delete_outline),
                            label: const Text('Eliminar'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.red,
                              side: const BorderSide(color: Colors.red),
                              padding: const EdgeInsets.all(12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                ],

                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  static Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    String taskId,
  ) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar tarea'),
        content: const Text('¿Estás seguro? Esta acción no se puede deshacer.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    await ref.read(taskActionControllerProvider.notifier).deleteTask(taskId);

    if (!context.mounted) return;
    final hasError = ref.read(taskActionControllerProvider).hasError;
    if (!hasError) {
      Navigator.pop(context);
    }
  }

  static String _readableError(Object error) {
    final raw = error.toString();
    if (raw.startsWith('Exception: ')) {
      return raw.replaceFirst('Exception: ', '');
    }
    return raw;
  }
}

class _DetailPlaceholder extends StatelessWidget {
  const _DetailPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Icon(Icons.image_outlined, size: 60, color: Colors.grey),
    );
  }
}
