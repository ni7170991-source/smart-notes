import 'package:flutter/material.dart';
class TextWidget extends StatelessWidget {
  final String text;
  final String subtext;
  final VoidCallback onTap;
  const TextWidget({super.key, required this.text, required this.subtext, required this.onTap});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(text),
        SizedBox(width: width*0.01,),
        InkWell(
          onTap:onTap ,
          child: Text(subtext,style:TextStyle(color: Colors.blue,fontWeight:FontWeight.bold,fontSize: 14) ,),
        ),
      ],
    );
  }
}
