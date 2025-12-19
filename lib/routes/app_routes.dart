import 'package:ecommerce/ui/screens/category/category_list_screen.dart';
import 'package:flutter/widgets.dart';
import '../ui/screens/splash/splash_screen.dart';
import '../ui/screens/auth/login_screen.dart';
import '../ui/screens/auth/signup_screen.dart';
import '../ui/screens/auth/forgot_password_screen.dart';
import '../ui/screens/bag/bag_screen.dart';
import '../ui/screens/favorites/favorites_screen.dart';
import '../ui/screens/profile/profile_screen.dart';
import '../ui/screens/category/category_items_screen.dart';
import '../ui/widgets/bottom_nav/custom_bottom_nav.dart';
import '../ui/screens/home/home_screen.dart';
import '../ui/screens/category/all_product_list_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const signup = '/signup';
  static const forgot = '/forgot';
  static const products = '/products';
  static const categories = '/categories';
  static const categoryItems = '/category-items';
  static const bag = '/bag';
  static const favorites = '/favorites';
  static const profile = '/profile';
  static const custom = '/custom';
  static const home = '/home';
  static const allProductsList = '/all-products-list';

  static final Map<String, WidgetBuilder> routes = {
    splash: (_) => const SplashScreen(),
    login: (_) => const LoginScreen(),
    signup: (_) => const SignUpScreen(),
    forgot: (_) => const ForgotPasswordScreen(),
    products: (_) => const ProductListScreen(),
    favorites: (_) => const FavoritesScreen(),
    categoryItems: (_) => const CategoryItemsScreen(),
    bag: (_) => const BagScreen(),
    profile: (_) => const ProfileScreen(),
    custom: (_) => CustomBottomNav(),
    home: (_) => const HomeScreen(),
    allProductsList: (_) => const AllProductsListScreen(),
  };
}
