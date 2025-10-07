import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Color? background; // warna background opsional
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    required this.title,
    this.background,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: background ?? Colors.pink.shade600, // default warna pink elegan
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
          letterSpacing: 0.5,
        ),
      ),
      centerTitle: true,
      elevation: 3,
      shadowColor: Colors.pink.shade100,
      iconTheme: const IconThemeData(color: Colors.white), // agar icon tetap putih
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
