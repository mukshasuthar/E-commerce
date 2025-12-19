import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FavoriteCircleBtn extends StatelessWidget {
  final String svgPath;
  final VoidCallback? onTap;

  const FavoriteCircleBtn({super.key, required this.svgPath, this.onTap,});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        // color: Colors.white,
        // boxShadow: const [
        //   BoxShadow(
        //     color: Color.fromARGB(66, 149, 149, 149), 
        //     blurRadius: 10, 
        //     spreadRadius: 0.5, 
        //     // offset: Offset(1,0), 
        //   ),
        // ],
      ),
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: 36,
          height: 36,
          child: Container(
            decoration: const BoxDecoration(shape: BoxShape.circle),
            alignment: Alignment.center,
            child: SizedBox(
              width: 24,
              height: 24,
              child: Center(
                child: SvgPicture.asset(
                  svgPath,
                  width: 19,
                  height: 19,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
