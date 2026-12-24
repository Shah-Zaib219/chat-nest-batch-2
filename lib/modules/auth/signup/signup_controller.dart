import 'package:chat_nest/data/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();

  final isLoading = false.obs; // shows the spinner on the button

  final hidePassword = true.obs;
  final hideConfirmPassword = true.obs;

  void togglePassword() {
    hidePassword.value = !hidePassword.value;
  }

  void toggleConfirmPassword() {
    hideConfirmPassword.value = !hideConfirmPassword.value;
  }

  void signUp() {
    // if (!formKey.currentState!.validate()) return;
    // TODO: create the account with Firebase (set isLoading), then open Home

    String name=nameCtrl.text.trim();
    String email=emailCtrl.text.trim();
    String pass=passwordCtrl.text.trim();
    AuthService.signUp(name: name, email: email, password: pass);
  }

  void goToLogin() {
    Get.back();
  }

  @override
  void onClose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    passwordCtrl.dispose();
    confirmCtrl.dispose();
    super.onClose();
  }
}
