import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FilterSortBar extends StatelessWidget {
  final String filterIcon;
  final String sortIcon;
  final String gridIcon;

  final VoidCallback onFilterTap;
  final VoidCallback onSortTap;
  final VoidCallback onGridTap;

  const FilterSortBar({
    super.key,
    required this.filterIcon,
    required this.sortIcon,
    required this.gridIcon,
    required this.onFilterTap,
    required this.onSortTap,
    required this.onGridTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.grey.withOpacity(0.1),
        //     spreadRadius: 5,
        //     blurRadius: 7,
        //     offset: const Offset(0, 3),
        //   ),
        // ],
      ),
      margin: EdgeInsets.only(top: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: onFilterTap,
            child: Row(
              children: [
                SvgPicture.asset(filterIcon, width: 20),
                const SizedBox(width: 6),
                const Text(
                  "Filters",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'metropolis',
                  ),
                ),
              ],
            ),
          ),

          GestureDetector(
            onTap: onSortTap,
            child: Row(
              children: [
                SvgPicture.asset(sortIcon, width: 18),
                const SizedBox(width: 6),
                const Text(
                  "Price: lowest to high",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'metropolis',
                  ),
                ),
              ],
            ),
          ),

          GestureDetector(
            onTap: onGridTap,
            child: SvgPicture.asset(gridIcon, width: 22),
          ),
        ],
      ),
    );
  }
}
