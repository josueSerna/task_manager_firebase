import 'dart:convert';
import 'dart:io';

import 'package:aprobador_gestiones_trabajo/Auth/data/exceptions/app_exception.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/domain/entities/task.dart';
import 'package:aprobador_gestiones_trabajo/Tasks/domain/models/task_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;

class TaskRemoteDatasource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  TaskRemoteDatasource({required this.firestore, required this.auth});

  CollectionReference<Map<String, dynamic>> get _tasks =>
      firestore.collection('tasks');

  String get _uid {
    final uid = auth.currentUser?.uid;
    if (uid == null) {
      throw AppException('No hay sesión activa');
    }
    return uid;
  }

  Stream<List<TaskModel>> watchTasks() {
    return _tasks
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map(TaskModel.fromDocument).toList());
  }

  Stream<TaskModel> watchTaskId(String taskId) {
    return _tasks.doc(taskId).snapshots().map((doc) {
      if (!doc.exists) {
        throw AppException('Tarea no encontrada');
      }
      return TaskModel.fromDocument(doc);
    });
  }

  Future<void> createTask({
    required String name,
    required String description,
    required String image,
    required List<String> tags,
  }) async {
    final username = await getCurrentUsername();
    final now = FieldValue.serverTimestamp();

    await _tasks.add({
      'nameTask': name,
      'description': description,
      'image': image,
      'tags': tags,
      'status': TaskStatus.pending.value,
      'createdBy': _uid,
      'createdByUsername': username,
      'createdAt': now,
      'updatedAt': now,
    });
  }

  Future<void> editTask({
    required taskId,
    required String name,
    required String description,
    required String image,
    required List<String> tags,
  }) async {
    await _tasks.doc(taskId).update({
      'nameTask': name,
      'description': description,
      'image': image,
      'tags': tags,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateStatus({
    required String taskId,
    required TaskStatus status,
  }) async {
    await _tasks.doc(taskId).update({
      'status': status.value,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteTask(String taskId) async {
    await _tasks.doc(taskId).delete();
  }

  Future<String> getCurrentUsername() async {
    final doc = await firestore.collection('users').doc(_uid).get();
    final data = doc.data();
    return (data?['username'] as String?) ?? 'Usuario';
  }
}

class TaskImageDatasource {
  static const _cloudinaryCloudName = 'dafwnsgzc';
  static const _cloudinaryUploadPreset = 'taskwork_unsigned';

  Future<String> uploadTaskImage(File image) async {
    final uri = Uri.parse(
      'https://api.cloudinary.com/v1_1/$_cloudinaryCloudName/image/upload',
    );

    final request = http.MultipartRequest('POST', uri)
      ..fields['upload_preset'] = _cloudinaryUploadPreset
      ..files.add(await http.MultipartFile.fromPath('file', image.path));

    final response = await request.send();

    if (response.statusCode != 200) {
      throw AppException('Erro al subir imagen : ${response.statusCode}');
    }
    final body = jsonDecode(await response.stream.bytesToString());
    return body['secure_url'] as String;
  }
}
