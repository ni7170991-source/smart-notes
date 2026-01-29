import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smartnotes/screens/login_screens.dart';
class AppbarWidget extends StatelessWidget {
  const AppbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("My Notes",style: TextStyle(
          color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),),
        IconButton(onPressed: (){Get.to(Login());},
          icon:Icon(Icons.logout_outlined),color: Colors.white,) ,
      ],);
  }
}
