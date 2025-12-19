import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class MyCustomNavBar extends StatelessWidget {
  final NavBarConfig navBarConfig;

  const MyCustomNavBar({super.key, required this.navBarConfig,});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 83,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(255, 255, 255, 1),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.6), 
            spreadRadius: 5, 
            blurRadius: 7, 
            offset: const Offset(0, 3), 
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          for (int i = 0; i < navBarConfig.items.length; i++)
            Expanded(
              child: InkWell(
                onTap: () => navBarConfig.onItemSelected(i),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 28,
                      child: navBarConfig.selectedIndex == i
                          ? navBarConfig.items[i].icon
                          : navBarConfig.items[i].inactiveIcon,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      navBarConfig.items[i].title ?? "",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                        color: navBarConfig.selectedIndex == i
                            ? Colors.red
                            : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}