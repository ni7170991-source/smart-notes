import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controller/note_controller.dart';
class FloatingButtonWidget extends StatelessWidget {
   FloatingButtonWidget({super.key});
  final NoteController controller = Get.put(NoteController());
  TextEditingController noteController = TextEditingController() ;
  @override
  Widget build(BuildContext context) {
    return  FloatingActionButton(
      onPressed: () {
showModalBottomSheet(context: context, builder: (context) => Container(
  padding: EdgeInsets.all(15),
  height: 250, width: double.infinity, color: Colors.white,child: Column(
    children: [
      TextField(
      controller:noteController ,
      decoration: InputDecoration(
        hintText: 'Please add not here :',
            label: Text('Note')
      ),),
      Spacer() ,
      Row(children: [ElevatedButton(onPressed: (){
        if(noteController.text.isNotEmpty){
          controller.addItem(title: "New Note", content: noteController.text);
          // 2. مسح النص من الحقل بعد الحفظ
          noteController.clear();
          // 3. إغلاق الـ BottomSheet تلقائياً بعد الحفظ
          Get.back();
          // 4. إظهار رسالة نجاح
          Get.snackbar("نجاح", "تمت إضافة الملاحظة بنجاح",
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.green.withOpacity(0.5));
        }else{
          Get.snackbar("خطأ", "لا يمكن إضافة ملاحظة فارغة");
        }
        // controller.addItem(item: noteController.text) ;
      }, child: Text('Save'))],)
    ],
  ),),) ;
      },
      backgroundColor: const Color(0xFF6366F1), // يمكنك استخدام نفس لون الملاحظات
      child: const Icon(Icons.add, color: Colors.white), // أيقونة الزائد
    );
  }
}
