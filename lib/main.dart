import 'package:chat_nest/app/theme/app_theme.dart';
import 'package:chat_nest/firebase_options.dart';
import 'package:chat_nest/modules/auth/login/login_view.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp( ChatNest());
}

class ChatNest extends StatelessWidget{
ChatNest({super.key});
@override
  Widget build(BuildContext context) {
    // TODO: implement build
   
    return GetMaterialApp(
      title: "ChatNest",
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: LoginView()      // Scaffold(
      //   appBar: AppBar(title: Text("Chat Next App"),),
      //   body: Center(
      //     child: Text("Chat Nest App"),
      //   ),
      // ),

    );
  }
}
