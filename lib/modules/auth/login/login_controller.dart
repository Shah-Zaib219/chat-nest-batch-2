import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class LoginController extends GetxController{
  final loginFormkey=GlobalKey<FormState>();

  final emailCtrl=TextEditingController();
  final passwordCtrl=TextEditingController();


void login(){
  print(emailCtrl.text);
}
}