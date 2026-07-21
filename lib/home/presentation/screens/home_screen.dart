import 'package:aprobador_gestiones_trabajo/Auth/presentation/providers/auth_provider.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/presentation/providers/task_providers.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/presentation/screens/create_task_screen.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/presentation/widgets/task_card.dart';
import 'package:aprobador_gestiones_trabajo/core/colors/colors.dart';
import 'package:aprobador_gestiones_trabajo/home/presentation/screens/details_screen.dart';
import 'package:aprobador_gestiones_trabajo/home/presentation/widgets/drawer_home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(tasksStreamProvider);
    final authState = ref.watch(authStateProvider);

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      drawer: const DrawerHome(currentIndex: 0),
      appBar: AppBar(
        iconTheme: IconThemeData(color: primaryColor),
        title: Text(
          'TaskFlow',
          style: TextStyle(
            fontSize: 25,
            color: primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: authState.when(
              data: (user) {
                final username = user?.username ?? 'Usuario';
                final initial = username.isNotEmpty
                    ? username.substring(0, 1).toUpperCase()
                    : 'U';
                return CircleAvatar(
                  backgroundColor: primaryColor,
                  child: Text(
                    initial,
                    style: const TextStyle(color: Colors.white),
                  ),
                );
              },
              loading: () => CircleAvatar(
                backgroundColor: primaryColor,
                child: const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                ),
              ),
              error: (_, __) => CircleAvatar(
                backgroundColor: primaryColor,
                child: const Text('?', style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Mis Tareas',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: tasksAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(
                  child: Text('Error: $error', textAlign: TextAlign.center),
                ),
                data: (tasks) {
                  if (tasks.isEmpty) {
                    return const Center(
                      child: Text(
                        'No hay tareas aún.\nCrea la primera con el botón +',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tienes ${tasks.length} tarea${tasks.length == 1 ? '' : 's'}',
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: ListView.builder(
                          itemCount: tasks.length,
                          itemBuilder: (context, index) {
                            final task = tasks[index];
                            return TaskCard(
                              task: task,
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      DetailsScreen(taskId: task.id),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CreateTaskScreen()),
        ),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}
