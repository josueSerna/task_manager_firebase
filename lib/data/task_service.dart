import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;

class TaskService {
  static final _col = FirebaseFirestore.instance.collection('tasks');
  static String get _uid => FirebaseAuth.instance.currentUser!.uid;

  static Stream<QuerySnapshot> streamTasks() {
    return _col.orderBy('createdAt', descending: true).snapshots();
  }

  static Stream<DocumentSnapshot> streamTask(String taskId) {
    return _col.doc(taskId).snapshots();
  }

  static const _cloudinaryCloudName = 'dafwnsgzc';
  static const _cloudinaryUploadPreset = 'taskwork_unsigned';

  static Future<String> uploadTaskImage(File image) async {
    final uri = Uri.parse(
      'https://api.cloudinary.com/v1_1/$_cloudinaryCloudName/image/upload',
    );
    final request = http.MultipartRequest('POST', uri)
      ..fields['upload_preset'] = _cloudinaryUploadPreset
      ..files.add(await http.MultipartFile.fromPath('file', image.path));

    final response = await request.send();
    if (response.statusCode != 200) {
      throw Exception('Error al subir imagen: ${response.statusCode}');
    }
    final body = jsonDecode(await response.stream.bytesToString());
    return body['secure_url'] as String;
  }

  static Future<void> createTask({
    required String nameTask,
    required String description,
    required String imageUrl,
    required List<String> tags,
    required String username,
  }) async {
    final now = FieldValue.serverTimestamp();
    await _col.add({
      'nameTask': nameTask,
      'description': description,
      'imageUrl': imageUrl,
      'tags': tags,
      'status': 'PENDIENTE',
      'createdBy': _uid,
      'createdByUsername': username,
      'createdAt': now,
      'updatedAt': now,
    });
  }

  static Future<void> updateStatus(String taskId, String status) async {
    await _col.doc(taskId).update({
      'status': status,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  static Future<void> editTask(
    String taskId, {
    required String nameTask,
    required String description,
    required String imageUrl,
    required List<String> tags,
  }) async {
    await _col.doc(taskId).update({
      'nameTask': nameTask,
      'description': description,
      'imageUrl': imageUrl,
      'tags': tags,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  static Future<void> deleteTask(String taskId) async {
    await _col.doc(taskId).delete();
  }

  static Future<String> getCurrentUsername() async {
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(_uid)
        .get();
    return doc.data()?['username'] ?? 'Usuario';
  }
}
