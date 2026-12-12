import 'package:flutter/material.dart';

import '../core/theme.dart';

/// Logo AGRO NUSANTARA: daun hijau dengan matahari kuning.
class AgroLogo extends StatelessWidget {
  const AgroLogo({super.key, this.size = 44});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [AppColors.green, AppColors.darkGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: size * 0.12,
            right: size * 0.14,
            child: Container(
              width: size * 0.22,
              height: size * 0.22,
              decoration: const BoxDecoration(
                color: AppColors.yellow,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Icon(Icons.eco, color: Colors.white, size: size * 0.56),
        ],
      ),
    );
  }
}
