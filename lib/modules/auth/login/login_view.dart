import 'package:chat_nest/app/theme/app_colors.dart';
import 'package:chat_nest/app/theme/app_text_styles.dart';
import 'package:chat_nest/modules/auth/login/login_controller.dart';

import 'package:chat_nest/widgets/auth_link.dart';
import 'package:chat_nest/widgets/custom_widgets/custom_button.dart';
import 'package:chat_nest/widgets/custom_widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 32),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Icon(
                    Icons.chat_bubble,
                    size: 48,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 24),
                const Text('Welcome back', style: AppTextStyles.heading),
                const SizedBox(height: 8),
                const Text(
                  'Log in to continue chatting',
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: 32),
                CustomTextField(
                  controller: controller.emailCtrl,
                  hint: "Email Address",
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 20),

                Obx(
                  () => CustomTextField(
                    controller: controller.passwordCtrl,
                    hint: "Password",
                    icon: Icons.lock_outline,
                    obscure: controller.hidePassword.value,
                    suffix: IconButton(
                      tooltip: controller.hidePassword.value
                          ? "Show Paasword"
                          : 'Hide Password',
                      icon: Icon(
                        controller.hidePassword.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                      onPressed: controller.togglePassword,
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                Obx(
                  () =>
                      CustomButton(label: 'Login', onPressed: controller.login, loading: controller.isLoading.value,),
                ),
                const SizedBox(height: 16),
                AuthLink(
                  text: "Don't have an account?",
                  linkText: 'Sign up',
                  onTap: controller.goToSignup,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
