// import 'package:chat_nest/app/theme/app_text_styles.dart';
// import 'package:chat_nest/modules/auth/signup/signup_controller.dart';
// import 'package:chat_nest/widgets/app_button.dart';
// import 'package:chat_nest/widgets/app_text_field.dart';
// import 'package:chat_nest/widgets/auth_link.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class SignupView extends GetView<SignupController> {
//   const SignupView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
//           child: Form(
//             key: controller.formKey,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 Align(
//                   alignment: Alignment.centerLeft,
//                   child: IconButton(
//                     tooltip: 'Back',
//                     // Lines the arrow up with the heading below
//                     padding: EdgeInsets.zero,
//                     alignment: Alignment.centerLeft,
//                     icon: const Icon(Icons.arrow_back_ios_new, size: 20),
//                     onPressed: controller.goToLogin,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 const Text('Create account', style: AppTextStyles.heading),
//                 const SizedBox(height: 8),
//                 const Text(
//                   'Join ChatNest in less than a minute',
//                   style: AppTextStyles.caption,
//                 ),
//                 const SizedBox(height: 24),
//                 AppTextField(
//                   controller: controller.nameCtrl,
//                   hint: 'Full name',
//                   icon: Icons.person_outline,
//                   keyboardType: TextInputType.name,
//                 ),
//                 const SizedBox(height: 16),
//                 AppTextField(
//                   controller: controller.emailCtrl,
//                   hint: 'Email address',
//                   icon: Icons.mail_outline,
//                   keyboardType: TextInputType.emailAddress,
//                 ),
//                 const SizedBox(height: 16),
//                 AppTextField(
//                   controller: controller.passwordCtrl,
//                   hint: 'Password',
//                   icon: Icons.lock_outline,
//                   obscure: true,
//                 ),
//                 const SizedBox(height: 16),
//                 AppTextField(
//                   controller: controller.confirmCtrl,
//                   hint: 'Confirm password',
//                   icon: Icons.lock_outline,
//                   obscure: true,
//                   textInputAction: TextInputAction.done,
//                 ),
//                 const SizedBox(height: 24),
//                 Obx(
//                   () => AppButton(
//                     label: 'Sign Up',
//                     loading: controller.isLoading.value,
//                     onPressed: controller.signUp,
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 AuthLink(
//                   text: 'Already have an account?',
//                   linkText: 'Log in',
//                   onTap: controller.goToLogin,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
