class Task {
  final String id;
  final String image;
  final String name;
  final String description;
  final TaskStatus status;
  final List<String> tags;
  final String createdBy;
  final String createdByUsername;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Task({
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

  Task copyWith({
    final String? id,
    final String? image,
    final String? name,
    final String? description,
    final TaskStatus? status,
    final List<String>? tags,
    final String? createdBy,
    final String? createdByUsername,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) {
    return Task(
      id: id ?? this.id,
      image: image ?? this.image,
      name: name ?? this.name,
      description: description ?? this.description,
      status: status ?? this.status,
      tags: tags ?? this.tags,
      createdBy: createdBy ?? this.createdBy,
      createdByUsername: createdByUsername ?? this.createdByUsername,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

enum TaskStatus { pending, inProgress, approved, notFulfilled }

extension TaskStatusX on TaskStatus {
  String get value {
    switch (this) {
      case TaskStatus.pending:
        return 'PENDIENTE';
      case TaskStatus.inProgress:
        return 'EN PROGRESO';
      case TaskStatus.approved:
        return 'APROBADO';
      case TaskStatus.notFulfilled:
        return 'NO CUMPLIDA';
    }
  }

  static TaskStatus fromString(String raw) {
    switch (raw) {
      case 'EN PROGRESO':
        return TaskStatus.inProgress;
      case 'APROBADO':
      case 'APROBADA':
        return TaskStatus.approved;
      case 'NO CUMPLIDA':
        return TaskStatus.notFulfilled;
      case 'PENDIENTE':
      default:
        return TaskStatus.pending;
    }
  }
}
