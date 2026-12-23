import 'package:chat_nest/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();


  final hidePassword=true.obs;


  void togglePassword(){
    hidePassword.value=!hidePassword.value;
  }

  void login() {
    if (!formKey.currentState!.validate()) return;
    // TODO: log in with Firebase (set isLoading), then open Home
  }

  void forgotPassword() {
    // TODO: send the password reset email
  }

  void goToSignup() {
    Get.toNamed(AppRoutes.signup);
  }

  @override
  void onClose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();
    super.onClose();
  }
}
