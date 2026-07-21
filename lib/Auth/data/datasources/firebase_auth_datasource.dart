import 'package:aprobador_gestiones_trabajo/Auth/data/exceptions/app_exception.dart';
import 'package:aprobador_gestiones_trabajo/Auth/domain/entities/auth_user.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthDatasource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;

  FirebaseAuthDatasource({required this.firebaseAuth, required this.firestore});

  Stream<AuthUser?> authStateChanges() {
    return firebaseAuth.authStateChanges().asyncMap((user) async {
      if (user == null) return null;

      final doc = await firestore.collection('users').doc(user.uid).get();
      final data = doc.data() ?? <String, dynamic>{};

      return AuthUser(
        id: user.uid,
        email: user.email ?? '',
        username: data['username'] ?? '',
        role: data['role'] ?? 'worker',
      );
    });
  }

  Future<AuthUser> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = credential.user!.uid;
      final doc = await firestore.collection('users').doc(uid).get();
      final data = doc.data() ?? <String, dynamic>{};

      return AuthUser(
        id: uid,
        email: credential.user!.email ?? '',
        username: data['username'] ?? '',
        role: data['role'] ?? 'worker',
      );
    } on FirebaseException catch (e) {
      throw AppException(_mapAuthError(e.code));
    } catch (_) {
      throw const AppException('No se puedo iniciar sesión');
    }
  }

  Future<AuthUser> register({
    required String email,
    required String password,
    required String username,
  }) async {
    try {
      final credential = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = credential.user!.uid;

      await firestore.collection('users').doc(uid).set({
        'username': username,
        'email': email,
        'role': 'worker',
        'createdAt': FieldValue.serverTimestamp(),
      });

      return AuthUser(
        id: uid,
        email: email,
        username: username,
        role: 'worker',
      );
    } on FirebaseAuthException catch (e) {
      throw AppException(_mapAuthError(e.code));
    } catch (_) {
      throw const AppException('No se puedo registrar el usuario');
    }
  }

  Future<void> signOut() async {
    await firebaseAuth.signOut();
  }

  String _mapAuthError(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'Este correo ya está registrado';
      case 'invalid-email':
        return 'Correo inválido';
      case 'weak-password':
        return 'La contraseña es muy débil';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Correo o contraseña incorrectos';
      case 'user-disabled':
        return 'Esta cuenta ha sido deshabilitada';
      case 'too-many-requests':
        return 'Demasiados intentos. Intenta más tarde';
      default:
        return 'Ocurrió un error de autenticación';
    }
  }
}
