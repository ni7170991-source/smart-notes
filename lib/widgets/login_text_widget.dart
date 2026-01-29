import 'package:flutter/material.dart';
class LoginTextWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  const LoginTextWidget({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return  Container(
      width: width,
      height: height*0.2,
      color: Colors.white,
      child:Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title,style: TextStyle(fontWeight: FontWeight.bold,fontSize:30,color: Colors.black),),
          SizedBox(height: height*0.01,),
          Text(subtitle,),
        ],
      ) ,
    );
  }
}
