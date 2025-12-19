import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool showBack;
  final bool showSearch;
  final bool showShadow;

  final String? backIcon;
  final String? searchIcon;

  final VoidCallback? onSearchTap;
  final VoidCallback? onBackTap;

  const CustomAppBar({
    super.key,
    this.title,
    this.showBack = false,
    this.showSearch = false,
    this.showShadow = false,
    this.backIcon,
    this.searchIcon,
    this.onSearchTap,
    this.onBackTap,
    required String leftIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: showShadow ? 6 : 0,
      shadowColor: Colors.black.withOpacity(0.25),
      // color: Colors.white, 

      child: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,

        leading: showBack
            ? IconButton(
                onPressed: onBackTap ?? () => Navigator.pop(context),
                icon: SvgPicture.asset(
                  backIcon ?? "assets/icons/Chevron.svg",
                  width: 9.3,
                  height: 16,
                  color: const Color.fromRGBO(34, 34, 34, 1),
                ),
              )
            : const SizedBox(width: 48),

        title: title != null
            ? Text(
                title!,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontFamily: 'metropolis',
                  fontWeight: FontWeight.w400,
                ),
              )
            : const SizedBox(),

        actions: [
          showSearch
              ? IconButton(
                  onPressed: onSearchTap,
                  icon: SvgPicture.asset(
                    searchIcon ?? "assets/icons/search.svg",
                    width: 24,
                    height: 24,
                    color: Colors.black,
                  ),
                )
              : const SizedBox(width: 48),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
