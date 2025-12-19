import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SocialButton extends StatelessWidget {
  final String iconPath;
  final double size;

  const SocialButton({super.key, required this.iconPath, this.size = 28});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      width: 92,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.11),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Center(child: SvgPicture.asset(iconPath, height: 24, width: 23,)),
    );
  }
}