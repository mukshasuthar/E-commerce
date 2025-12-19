import 'package:flutter/material.dart';

class SummerSalesBanner extends StatelessWidget {
  const SummerSalesBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 100,
        width: 343,
        padding: const EdgeInsets.symmetric(vertical: 22),
        decoration: BoxDecoration(
          color: const Color.fromRGBO(219, 48, 34, 1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "SUMMER SALES",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontFamily: 'metropolis',
                fontWeight: FontWeight.w400,
              ),
            ),
            Text(
              "Up to 50% off",
              style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
