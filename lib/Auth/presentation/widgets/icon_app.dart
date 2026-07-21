import 'package:aprobador_gestiones_trabajo/core/colors/colors.dart';
import 'package:flutter/material.dart';

class IconApp extends StatelessWidget {
  const IconApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(Icons.flash_on_rounded, color: Colors.white, size: 50),
    );
  }
}
