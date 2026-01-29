import 'package:flutter/material.dart';
import 'package:get/get.dart';
class TextFieldWidget extends StatelessWidget {
  final String text;
  final String hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool isPassword;
  TextFieldWidget({super.key, required this.text, required this.hint, required this.controller, this.isPassword=false, this.validator,});
  final RxBool _isObscure =true.obs;
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return   SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(padding: EdgeInsets.only(left: 8.0, bottom: 8.0),
            child: Text(text,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16,color:Colors.black),),
          ),
         isPassword? Obx(()=>  TextFormField(
          controller: controller,
          obscureText: isPassword?_isObscure.value:false,
          validator:  validator,
          decoration: InputDecoration(
            hintText: hint,
            helperStyle: TextStyle(color: Colors.grey),
            filled: true,
            fillColor: Colors.white,
            suffixIcon: isPassword
                ? Obx(() => IconButton(
              icon: Icon(
                _isObscure.value ? Icons.visibility_off : Icons.visibility,
                color: Colors.grey,
              ),
              onPressed: () => _isObscure.toggle(),
            ))
                : null,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20.0),
              borderSide: const BorderSide(color: Color(0xFFE0E6ED), width: 1),
            ),
          ),

        ),
        ): TextFormField(
           controller: controller,
           obscureText: false,
           validator: validator,
           decoration: InputDecoration(
             hintText: hint,
             helperStyle: TextStyle(color: Colors.grey),
             filled: true,
             fillColor: Colors.white,
             enabledBorder: OutlineInputBorder(
               borderRadius: BorderRadius.circular(20.0),
               borderSide: const BorderSide(color: Color(0xFFE0E6ED), width: 1),
             ),
           ),
         ),
        ],
      ),
    );
  }
}
