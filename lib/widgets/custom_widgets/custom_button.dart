import 'package:chat_nest/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget{

  final String label;
  final bool loading;
final VoidCallback onPressed;
  CustomButton({super.key, required this.label,  this.loading=true, 
  required this.onPressed});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return DecoratedBox(decoration: BoxDecoration(
borderRadius: BorderRadius.circular(12),
boxShadow: [
  BoxShadow(
    color: AppColors.primary.withValues(alpha: 0.3),
    blurRadius: 16,
    offset: const Offset(0, 6)
  )
]
    ),
    child: ElevatedButton(onPressed: onPressed, child: loading? const SizedBox(
      height: 22,
      width: 22,
      child: CircularProgressIndicator(strokeWidth: 2.5,
      color: AppColors.primary,),):Text(label),
    ));
  }
}