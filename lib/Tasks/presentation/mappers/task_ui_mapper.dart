import 'package:aprobador_gestiones_trabajo/Tasks/domain/entities/task.dart';
import 'package:flutter/material.dart';

extension TaskStatusUiX on TaskStatus {
  Color get color {
    switch (this) {
      case TaskStatus.pending:
        return Colors.yellow.shade700;
      case TaskStatus.inProgress:
        return Colors.blue;
      case TaskStatus.approved:
        return Colors.green;
      case TaskStatus.notFulfilled:
        return Colors.orange;
    }
  }

  IconData get icon {
    switch (this) {
      case TaskStatus.pending:
        return Icons.priority_high_outlined;
      case TaskStatus.inProgress:
        return Icons.group_outlined;
      case TaskStatus.approved:
        return Icons.verified_outlined;
      case TaskStatus.notFulfilled:
        return Icons.cancel_outlined;
    }
  }

  String get hint {
    switch (this) {
      case TaskStatus.pending:
        return 'Urgente';
      case TaskStatus.inProgress:
        return 'Equipo';
      case TaskStatus.approved:
        return 'Completada';
      case TaskStatus.notFulfilled:
        return 'Pendiente de corrección';
    }
  }
}
