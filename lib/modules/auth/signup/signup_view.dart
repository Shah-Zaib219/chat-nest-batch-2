import 'package:chat_nest/app/theme/app_colors.dart';
import 'package:chat_nest/app/theme/app_text_styles.dart';
import 'package:chat_nest/modules/auth/signup/signup_controller.dart';
import 'package:chat_nest/widgets/auth_link.dart';
import 'package:chat_nest/widgets/custom_widgets/custom_button.dart';
import 'package:chat_nest/widgets/custom_widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupView extends GetView<SignupController> {
  const SignupView({super.key});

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
                const Text('Create account', style: AppTextStyles.heading),
                const SizedBox(height: 8),
                const Text(
                  'Join ChatNest in less than a minute',
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: 32),
                CustomTextField(
                  controller: controller.nameCtrl,
                  hint: 'Full Name',
                  icon: Icons.person_outline,
                  keyboardType: TextInputType.name,
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  controller: controller.emailCtrl,
                  hint: 'Email Address',
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 20),
                Obx(
                  () => CustomTextField(
                    controller: controller.passwordCtrl,
                    hint: 'Password',
                    icon: Icons.lock_outline,
                    obscure: controller.hidePassword.value,
                    suffix: IconButton(
                      tooltip: controller.hidePassword.value
                          ? 'Show Password'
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
                  () => CustomTextField(
                    controller: controller.confirmCtrl,
                    hint: 'Confirm Password',
                    icon: Icons.lock_outline,
                    textInputAction: TextInputAction.done,
                    obscure: controller.hideConfirmPassword.value,
                    suffix: IconButton(
                      tooltip: controller.hideConfirmPassword.value
                          ? 'Show Password'
                          : 'Hide Password',
                      icon: Icon(
                        controller.hideConfirmPassword.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                      onPressed: controller.toggleConfirmPassword,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Obx(
                  () => CustomButton(
                    label: 'Sign Up',
                    onPressed: controller.signUp,
                    loading: controller.isLoading.value,
                  ),
                ),
                const SizedBox(height: 16),
                AuthLink(
                  text: 'Already have an account?',
                  linkText: 'Log in',
                  onTap: controller.goToLogin,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
