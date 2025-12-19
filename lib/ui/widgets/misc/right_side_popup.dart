import 'package:flutter/material.dart';

class RightSidePopup extends StatelessWidget {
  final bool show;
  final AnimationController controller;
  final Animation<Offset> slideAnimation;
  final VoidCallback onClose;
  final Widget child;

  const RightSidePopup({
    super.key,
    required this.show,
    required this.controller,
    required this.slideAnimation,
    required this.onClose,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    if (!show) return const SizedBox();

    return Stack(
      children: [
        GestureDetector(
          onTap: onClose,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.black.withOpacity(0.2),
          ),
        ),

        AnimatedBuilder(
          animation: controller,
          builder: (_, popupChild) {
            return FractionalTranslation(
              translation: slideAnimation.value,
              child: Align(alignment: Alignment.centerRight, child: popupChild),
            );
          },
          child: Container(
            width: MediaQuery.of(context).size.width * 0.90,
            height: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(blurRadius: 20, color: Colors.black26)],
            ),
            child: child,
          ),
        ),
      ],
    );
  }
}

Widget buildCategoryItem(String text) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 14.0),
        child: Padding(
          padding: EdgeInsetsGeometry.only(left: 30),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 60,
              fontFamily: 'metropolis',
              fontWeight: FontWeight.w400,
              color: Color.fromRGBO(34, 34, 34, 1)
            ),
          ),
        ),
      ),
      Divider(height: 1, color: Color.fromRGBO(155, 155, 155, 0.1)),
    ],
  );
}