import 'package:flutter/material.dart';

class CategoryTabs extends StatelessWidget {
  final List<String> tabs;
  final int selectedIndex;
  final Function(int) onTap;
  const CategoryTabs({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Color.fromRGBO(249, 249, 249, 1),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(tabs.length, (i) {
          final bool isSelected = i == selectedIndex;
          return GestureDetector(
            onTap: () => onTap(i),
            child: Column(
              children: [
                Text(
                  tabs[i],
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'metropolis',
                    color: isSelected ? Colors.black : Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  height: 3,
                  width: isSelected ? 125 : 0,
                  color: Colors.red,
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
