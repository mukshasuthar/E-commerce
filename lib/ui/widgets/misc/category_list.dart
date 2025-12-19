import 'package:flutter/material.dart';

class BlackCategoryList extends StatelessWidget {
  final List<String> items;
  final int selectedIndex;
  final Function(int) onTap;

  const BlackCategoryList({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final bool isSelected = i == selectedIndex;
          return GestureDetector(
            onTap: () => onTap(i),
            child: Padding(
              padding: EdgeInsetsGeometry.only(left: 10),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.black : Colors.black87,
                  borderRadius: BorderRadius.circular(29),
                ),
              
                child: Center(
                  child: Text(
                    items[i],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'metropolis',
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
