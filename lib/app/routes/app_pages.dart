import 'package:ecommerce_app/app/modules/auth/binding/auth_binding.dart';
import 'package:ecommerce_app/app/modules/auth/binding/forget_bindings.dart';
import 'package:ecommerce_app/app/modules/auth/view/forget_password_screen.dart';
import 'package:ecommerce_app/app/modules/auth/view/otp_verification_screen.dart';
import 'package:ecommerce_app/app/modules/auth/view/reset_password_creen.dart';
import 'package:ecommerce_app/app/modules/auth/view/sign_in_screen.dart';
import 'package:ecommerce_app/app/modules/auth/view/sign_up_screen.dart';
import 'package:ecommerce_app/app/modules/cart/binding/cart_binding.dart';
import 'package:ecommerce_app/app/modules/cart/views/cart_screen.dart';
import 'package:ecommerce_app/app/modules/category/bindings/accessories_bindinds.dart';
import 'package:ecommerce_app/app/modules/category/bindings/catregory_bindings.dart';
import 'package:ecommerce_app/app/modules/category/bindings/everyone_binding.dart';
import 'package:ecommerce_app/app/modules/category/bindings/men_binding.dart';
import 'package:ecommerce_app/app/modules/category/bindings/women_binding.dart';
import 'package:ecommerce_app/app/modules/category/views/accessories.dart';
import 'package:ecommerce_app/app/modules/category/views/category_screen.dart';
import 'package:ecommerce_app/app/modules/category/views/everyone_screen.dart';
import 'package:ecommerce_app/app/modules/category/views/men_screen.dart';
import 'package:ecommerce_app/app/modules/category/views/women_screen.dart';
import 'package:ecommerce_app/app/modules/detailed_page/bindings/detailed_page_bindings.dart';
import 'package:ecommerce_app/app/modules/detailed_page/view/detailed_screen.dart';
import 'package:ecommerce_app/app/modules/home/bindings/home_binding.dart';
import 'package:ecommerce_app/app/modules/home/views/main_nav_holder.dart';
import 'package:ecommerce_app/app/modules/profile/settings/settings_view';
import 'package:ecommerce_app/app/modules/profile/view/edit_profile.dart';
import 'package:ecommerce_app/app/modules/splash/bindings/splash_binding.dart';
import 'package:get/get.dart';

import '../modules/splash/views/splash_view.dart';

// Import Home module

class AppPages {
  static final routes = [
    // Splash
    GetPage(
      name: '/splash',
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),

    // MAIN HOME (bottom nav holder)
    GetPage(
      name: '/home',
      page: () => const MainNavHolder(),
      binding: HomeBinding(),
    ),

    // Category Screens
    GetPage(name: '/women', page: () => const WomenScreen(), binding: WomenBinding()),
    GetPage(name: '/Men', page: () => const MenScreen(), binding: MenBinding()),
    GetPage(name: '/Everyone', page: () => const EveryoneScreen(), binding: EveryoneBinding()),
    GetPage(name: '/Accessories', page: () => const AccessoriesScreen(), binding: AccessoriesBinding()),
    GetPage(name: '/category', page: () => const CategoryScreen(), binding: CategoriesBinding()),

    // Product Detail
    GetPage(
      name: '/product-details',
      page: () => const ProductDetailScreen(),
      binding: ProductDetailBinding(),
    ),

    // Cart
    GetPage(
      name: '/cart',
      page: () => const CartScreen(),
      binding: CartBinding(),
    ),
    GetPage(
      name: '/login',
      page: () =>  SignInScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: '/signup',
      page: () =>  SignUpScreen(),
      binding: AuthBinding(),
    ),
    GetPage(name: '/forgot-password', page: () => const ForgotPasswordScreen(),
        // binding: ForgotPasswordBinding()
        ),
GetPage(name: '/otp', page: () => const OtpVerificationScreen()),
GetPage(name: '/reset-password', page: () => const ResetPasswordScreen()),
GetPage(
  name: '/edit-profile',
  page: () => const EditProfileScreen(),
),
GetPage(
  name: '/settings',
  page: () => const SettingsView(),
),

  ];
}

