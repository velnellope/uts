import 'package:flutter/material.dart';

class UniversityLogoPlaceholder extends StatelessWidget {
  final double size;
  final String? assetPath; // jika mau ganti ke asset

  const UniversityLogoPlaceholder({super.key, this.size = 64, this.assetPath});

  @override
  Widget build(BuildContext context) {
    if (assetPath != null) {
      return Image.asset(assetPath!, width: size, height: size, fit: BoxFit.contain);
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 6)],
      ),
      child: Center(
        child: Text('LOGO', style: TextStyle(color: Colors.pink.shade700, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
