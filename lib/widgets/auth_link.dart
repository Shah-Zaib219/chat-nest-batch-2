import 'package:chat_nest/app/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Bottom line of the auth screens, e.g. "Don't have an account? Sign up".
class AuthLink extends StatelessWidget {
  final String text;
  final String linkText;
  final VoidCallback onTap;

  const AuthLink({
    super.key,
    required this.text,
    required this.linkText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(text, style: AppTextStyles.caption),
          TextButton(onPressed: onTap, child: Text(linkText)),
        ],
      ),
    );
  }
}
