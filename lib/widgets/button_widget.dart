import 'package:flutter/material.dart';
class ButtonWidget extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const ButtonWidget({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return   MaterialButton(
      minWidth: width,
      height: height*0.06,
      color: Color(0XFF6366F1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      onPressed: onPressed,child:
    Text(text,style: TextStyle(color: Colors.white,
        fontSize: 20,fontWeight: FontWeight.bold),),
    );
  }
}
