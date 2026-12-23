import 'package:chat_nest/app/routes/app_routes.dart';
import 'package:chat_nest/modules/auth/login/login_controller.dart';
import 'package:chat_nest/modules/auth/login/login_view.dart';
import 'package:chat_nest/modules/auth/signup/signup_controller.dart';
import 'package:chat_nest/modules/auth/signup/signup_view.dart';
import 'package:get/get.dart';

class AppPages {
  AppPages._();

  static final pages = [
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => LoginController())),
    ),
    // GetPage(
    //   name: AppRoutes.signup,
    //   page: () => const SignupView(),
    //   binding: BindingsBuilder(() => Get.lazyPut(() => SignupController())),
    // ),
  ];
}
