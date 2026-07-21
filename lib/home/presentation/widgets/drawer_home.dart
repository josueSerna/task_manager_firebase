import 'package:aprobador_gestiones_trabajo/Auth/presentation/pages/auth_gate.dart';
import 'package:aprobador_gestiones_trabajo/Auth/presentation/providers/auth_controller_notifier.dart';
import 'package:aprobador_gestiones_trabajo/Auth/presentation/providers/auth_provider.dart';
import 'package:aprobador_gestiones_trabajo/core/colors/colors.dart';
import 'package:aprobador_gestiones_trabajo/home/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DrawerHome extends ConsumerStatefulWidget {
  final int currentIndex;

  const DrawerHome({super.key, required this.currentIndex});

  @override
  ConsumerState<DrawerHome> createState() => _DrawerHomeState();
}

class _DrawerHomeState extends ConsumerState<DrawerHome> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.currentIndex;
  }

  Future<void> _logout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cerrar sesión'),
        content: const Text('¿Seguro que quieres salir de tu cuenta?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Salir', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    await ref.read(authControllerProvider.notifier).signOut();

    if (!mounted) return;

    final authAction = ref.read(authControllerProvider);
    if (authAction.hasError) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_readableError(authAction.error!))),
      );
      return;
    }

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const AuthGate()),
      (route) => false,
    );
  }

  void _goToIndex(int index) {
    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0:
        Navigator.pop(context);
        break;
      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
        break;
    }
  }

  String _readableError(Object error) {
    final raw = error.toString();
    if (raw.startsWith('Exception: ')) {
      return raw.replaceFirst('Exception: ', '');
    }
    return raw;
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final authAction = ref.watch(authControllerProvider);
    final isLoading = authAction.isLoading;

    ref.listen<AsyncValue<void>>(authControllerProvider, (previous, next) {
      next.whenOrNull(
        error: (error, _) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(_readableError(error))));
        },
      );
    });

    return Drawer(
      child: SafeArea(
        child: authState.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Error al cargar usuario: $error'),
            ),
          ),
          data: (user) {
            final username = user?.username ?? 'Usuario';
            final email = user?.email ?? 'Sin correo';
            final initial = username.isNotEmpty
                ? username.substring(0, 1).toUpperCase()
                : 'U';

            return Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: primaryColor,
                        maxRadius: 25,
                        child: Text(
                          initial,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              username,
                              style: const TextStyle(
                                fontSize: 22,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 5),
                            Text(
                              email,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'ACTIVO',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.green,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                ListTile(
                  leading: Icon(
                    Icons.home_outlined,
                    color: _currentIndex == 0 ? primaryColor : Colors.black,
                  ),
                  title: Text(
                    'Home',
                    style: TextStyle(
                      color: _currentIndex == 0 ? primaryColor : Colors.black,
                      fontWeight: _currentIndex == 0
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                  onTap: () => _goToIndex(0),
                ),
                ListTile(
                  leading: Icon(
                    Icons.admin_panel_settings_outlined,
                    color: _currentIndex == 1 ? primaryColor : Colors.black,
                  ),
                  title: Text(
                    'Panel Admin',
                    style: TextStyle(
                      color: _currentIndex == 1 ? primaryColor : Colors.black,
                      fontWeight: _currentIndex == 1
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                  onTap: () => _goToIndex(1),
                ),
                ListTile(
                  leading: Icon(
                    Icons.person_4_outlined,
                    color: _currentIndex == 2 ? primaryColor : Colors.black,
                  ),
                  title: Text(
                    'Perfil',
                    style: TextStyle(
                      color: _currentIndex == 2 ? primaryColor : Colors.black,
                      fontWeight: _currentIndex == 2
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                  onTap: () => _goToIndex(2),
                ),
                const Spacer(),
                const Divider(),
                ListTile(
                  enabled: !isLoading,
                  leading: isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.logout, color: Colors.red),
                  title: const Text(
                    'Cerrar sesión',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: isLoading ? null : _logout,
                ),
                const SizedBox(height: 12),
              ],
            );
          },
        ),
      ),
    );
  }
}
