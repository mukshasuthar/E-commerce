import 'package:flutter/material.dart';

class MiddleBanner extends StatelessWidget {
  final String image;
  final String title;

  const MiddleBanner({super.key, required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 196,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        alignment: Alignment.bottomLeft,
        decoration: BoxDecoration(
        ),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 34,
            color: Colors.white,
            fontFamily: "metropolis",
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}
