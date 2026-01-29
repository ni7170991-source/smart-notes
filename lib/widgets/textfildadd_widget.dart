import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../controller/note_controller.dart';
class TextAdd extends StatelessWidget {
   TextAdd({super.key, this.initialText })
       :txtController=TextEditingController(text: initialText??"");
   final String? initialText;
  TextEditingController txtController = TextEditingController() ;
   final NoteController controller = Get.put(NoteController());
  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(16.0),
      child:Obx(()=> TextField(
        controller: txtController,
        onChanged: (value) {
          controller.currentTextUpdating = value; // تحديث النص في الكنترولر فوراً
        },
        maxLines: null, // ليأخذ النص مساحته الكاملة
        // 1. تحديد الحجم الابتدائي (مثلاً يبدأ بـ 5 أسطر)
        minLines: 20,
        decoration: InputDecoration(
            filled: true,
            fillColor:controller.selectedNoteColor.value,
            hintText: "Start writing here...",
            border: InputBorder.none,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: Colors.transparent),
            )
        ),
      ),)
    );
  }
}

