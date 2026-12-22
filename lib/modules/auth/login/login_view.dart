


import 'package:chat_nest/app/theme/app_colors.dart';
import 'package:chat_nest/app/theme/app_text_styles.dart';
import 'package:chat_nest/modules/auth/login/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginView extends StatelessWidget{
  LoginView({super.key});
  @override
  Widget build(BuildContext context) {
    final controller=Get.put(LoginController());
    // TODO: implement build
    return Scaffold(
      body: SafeArea(child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: controller.loginFormkey,
          child: Column(
            children: [
              const SizedBox(height: 20,),
              const Icon(Icons.chat_bubble_outline_rounded, size: 50, color: AppColors.primary,),

              const Text("Login to continue", style: AppTextStyles.caption,),
              const SizedBox(height: 32,),
              TextField(
                controller: controller.emailCtrl,
              ),
              SizedBox(height: 20,),
               TextField(
                // controller: controller.passwordCtrl,
              ),

              TextButton(onPressed: controller.login, child: Text("Login"))
            ],
          ),

        ),

      )),
    );
  }
}