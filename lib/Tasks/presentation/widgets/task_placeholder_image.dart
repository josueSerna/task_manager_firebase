import 'package:flutter/material.dart';

class TaskPlaceholderImage extends StatelessWidget {
  final double size;
  const TaskPlaceholderImage({super.key, this.size = 80});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      color: Colors.grey.shade200,
      child: const Icon(Icons.image_not_supported_outlined, color: Colors.grey),
    );
  }
}
