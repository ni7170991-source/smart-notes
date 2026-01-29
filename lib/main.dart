import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:smartnotes/controller/auth_controller.dart';
import 'firebase_options.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:smartnotes/screens/homepage_screens.dart';
import 'package:smartnotes/screens/login_screens.dart';
import 'package:smartnotes/screens/singup_screens.dart';




void main() async{
  // 1. التأكد من تهيئة روابط الويدجت قبل أي عمليات أخرى
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await Firebase.initializeApp(
    options:DefaultFirebaseOptions.currentPlatform,
  );
  Get.put(AuthController());
  runApp( MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
      ),
      initialRoute:"/" ,
      getPages: [
        GetPage(name: "/", page: ()=>Login()),
        GetPage(name: "/Signup", page: ()=>Signup()),
        GetPage(name: "/HomepageScreens", page: ()=>HomepageScreens()),
        // GetPage(name: "/EditNote", page: ()=>EidtNote()),
      ],
    );
  }
}

