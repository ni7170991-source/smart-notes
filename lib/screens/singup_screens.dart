import 'package:flutter/material.dart';
import 'package:smartnotes/screens/login_screens.dart';
import 'package:smartnotes/widgets/button_widget.dart';
import 'package:smartnotes/widgets/login_text_widget.dart';
import 'package:smartnotes/widgets/text_widget.dart';
import 'package:smartnotes/widgets/textfield_widget.dart';
import 'package:get/get.dart';
import '../controller/auth_controller.dart';
class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final AuthController authController = Get.find();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController nameController =TextEditingController();
  TextEditingController emailController =TextEditingController();
  TextEditingController passwordController =TextEditingController();
  TextEditingController confirmController =TextEditingController();
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      body:SafeArea(child:SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.056, vertical: height * 0.02),
        child: Column(
          children: [
          LoginTextWidget(title: "Create Account", subtitle: "Join us and start organizing your notes"),
            SizedBox(height: height*0.05,),
            TextFieldWidget(text: "Fall Name", hint: "Enter your name", controller: nameController,),
            SizedBox(height: height*0.01,),
            TextFieldWidget(text: "Email", hint: "Enter your email", controller: emailController,),
            SizedBox(height: height*0.01,),
            Form(
              key: _formKey,
                child:Column(
              children: [
                TextFieldWidget(text: "Password",
                  hint: "Create a password",
                  controller: passwordController,
                  isPassword: true,
                  validator: (value){
                  if(value == null|| value.isEmpty) return "الحقل مطلوب";
                  if(value.length< 6)return "كلمة المرور قصيرة جدا";
                  return null;
                  },
                ),
                SizedBox(height: height*0.01,),
                TextFieldWidget(text: "Confirm Password",
                  hint: "Confirm your password",
                  controller: confirmController,
                  isPassword: true,
                  validator: (value){
                  if(value==null|| value.isEmpty) return "الرجاء تاكيد كلمة المرور";
                  if(value!= passwordController.text){
                    return "كلمة المرور غير متاطبقتين";
                  }
                  return null;
                  },
                ),
              ],
            ) ),
            SizedBox(height: height*0.02,),
           Obx(()=> ButtonWidget(text: "Sign Up",
             onPressed: () async {
               await authController.authenticate(isLogin: false, email: emailController.text, password: passwordController.text,name: nameController.text);

             },),),
            SizedBox(height: height*0.01,),
            TextWidget(text: "Already have an account ? ", subtext: "Log In", onTap: () {Get.to(Login());  },),

          ],
        ),
      )),
    );
  }
}
