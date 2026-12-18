import 'package:chat_nest/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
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
      home: Scaffold(
        appBar: AppBar(title: Text("Chat Next App"),),
        body: Center(
          child: Text("Chat Nest App"),
        ),
      ),

    );
  }
}
