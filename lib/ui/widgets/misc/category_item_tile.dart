import 'package:flutter/material.dart';

class CategoryItemTile extends StatelessWidget {
  final String text;

  const CategoryItemTile({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 14.0),
          child: Padding(
            padding: const EdgeInsets.only(left: 30),
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                fontFamily: 'metropolis',
                fontWeight: FontWeight.w400,
                color: Color.fromRGBO(34, 34, 34, 1),
              ),
            ),
          ),
        ),
        const Divider(height: 1, color: Color.fromRGBO(155, 155, 155, 0.1)),
      ],
    );
  }
}
