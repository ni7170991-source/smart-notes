import 'package:flutter/material.dart';
import 'package:smartnotes/screens/singup_screens.dart';
import '../controller/auth_controller.dart';
import '../widgets/button_widget.dart';
import '../widgets/login_text_widget.dart';
import '../widgets/text_widget.dart';
import '../widgets/textfield_widget.dart';
import 'package:get/get.dart';
class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final AuthController authController = Get.find();
  TextEditingController emailController =TextEditingController();
  TextEditingController passwordController =TextEditingController();
  @override
  void dispose() {
    // تنظيف الذاكرة
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      body:SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: width * 0.056, vertical: height * 0.02),
          child:  Column(
            children: [
              LoginTextWidget(title: "Welcome", subtitle: "Sing in to continue to your notes"),
              SizedBox(height: height*0.05,),
              TextFieldWidget(text: 'Email', hint: "Enter your email", controller: emailController,),
              SizedBox(height: height*0.01,),
              TextFieldWidget(text: 'Password', hint: "Enter your Password", controller: passwordController,isPassword: true,),
              SizedBox(height: height*0.01,),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text("Forget password?", style: TextStyle(color: Colors.blue)),
                ),
              ),
          Obx(()=>ButtonWidget(
            text: "Login",
            onPressed: () async{
              await authController.authenticate(isLogin: true, email: emailController.text, password: passwordController.text);
            },
          ),),
              SizedBox(height: height*0.01,),
              TextWidget(text: "Dont have an account ? ", subtext: "Sing up", onTap: () {Get.to(Signup()) ; },),
            ],
          ),
        ),
      ),
    );
  }
}
