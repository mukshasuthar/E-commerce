// import 'package:ecommerce/data/models/cart_model.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/category/category_items_screen.dart';
import '../../screens/bag/bag_screen.dart';
import '../../screens/favorites/favorites_screen.dart';
import '../../screens/profile/profile_screen.dart';
import 'my_custom_navbar.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomBottomNav extends StatelessWidget {
  const CustomBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      tabs: [
        PersistentTabConfig(
          screen: const HomeScreen(),
          item: ItemConfig(
            title: "Home",
            icon: SvgPicture.asset("assets/icons/activated copy 4.svg"),
            inactiveIcon: SvgPicture.asset("assets/icons/home.svg"),
          ),
        ),
        PersistentTabConfig(
          screen: const CategoryItemsScreen(),
          item: ItemConfig(
            title: "Shop",
            icon: SvgPicture.asset("assets/icons/activated copy 2.svg"),
            inactiveIcon: SvgPicture.asset("assets/icons/inactive.svg"),
          ),
        ),
        PersistentTabConfig(
          screen: const BagScreen(),
          item: ItemConfig(
            title: "Bag",
            icon: SvgPicture.asset("assets/icons/activated copy.svg"),
            inactiveIcon: SvgPicture.asset("assets/icons/Vector.svg"),
          ),
        ),
        PersistentTabConfig(
          screen: const FavoritesScreen(),
          item: ItemConfig(
            title: "Favorites",
            icon: SvgPicture.asset("assets/icons/activated.svg"),
            inactiveIcon: SvgPicture.asset("assets/icons/inactive copy.svg"),
          ),
        ),
        PersistentTabConfig(
          screen: const ProfileScreen(),
          item: ItemConfig(
            title: "Profile",
            icon: SvgPicture.asset("assets/icons/activated copy 3.svg"),
            inactiveIcon: SvgPicture.asset("assets/icons/inactive copy 2.svg"),
          ),
        ),
      ],
      navBarBuilder: (navBarConfig) =>
          MyCustomNavBar(navBarConfig: navBarConfig, ),
    );
  }
}
