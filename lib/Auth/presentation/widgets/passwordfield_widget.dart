import 'package:flutter/material.dart';

class PasswordfieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final bool isVisible;
  final VoidCallback onToggle;

  const PasswordfieldWidget({
    super.key,
    required this.controller,
    required this.hint,
    required this.isVisible,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 2.0),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: controller,
        obscureText: isVisible,
        decoration: InputDecoration(
          border: InputBorder.none,
          prefixIcon: Icon(Icons.lock_outline),
          suffixIcon: IconButton(
            onPressed: onToggle,
            icon: Icon(
              isVisible
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
            ),
          ),
          hintText: hint,
          hintStyle: TextStyle(fontSize: 16),
          contentPadding: EdgeInsets.only(top: 10),
        ),
      ),
    );
  }
}
