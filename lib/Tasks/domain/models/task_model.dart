import 'package:aprobador_gestiones_trabajo/Tasks/domain/entities/task.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel {
  final String id;
  final String image;
  final String name;
  final String description;
  final String status;
  final List<String> tags;
  final String createdBy;
  final String createdByUsername;
  final DateTime createdAt;
  final DateTime updatedAt;

  const TaskModel({
    required this.id,
    required this.image,
    required this.name,
    required this.description,
    required this.status,
    required this.tags,
    required this.createdBy,
    required this.createdByUsername,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TaskModel.fromDocument(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? <String, dynamic>{};
    return TaskModel(
      id: doc.id,
      image: data['image'] as String? ?? '',
      name: data['nameTask'] as String? ?? '',
      description: data['description'] as String? ?? '',
      status: data['status'] as String? ?? 'PENDIENTE',
      tags: List<String>.from(data['tags'] as List? ?? const []),
      createdBy: data['createdBy'] as String? ?? '',
      createdByUsername: data['createdByUsername'] as String? ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Task toDomain() {
    return Task(
      id: id,
      image: image,
      name: name,
      description: description,
      status: TaskStatusX.fromString(status),
      tags: tags,
      createdBy: createdBy,
      createdByUsername: createdByUsername,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
