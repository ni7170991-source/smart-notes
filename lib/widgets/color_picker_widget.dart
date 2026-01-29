import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../controller/note_controller.dart';
import '../screens/editnote_screens.dart';
class ColorPickerWidget extends StatelessWidget {
  ColorPickerWidget({super.key});
  final NoteController controller = Get.put(NoteController());
  @override
  Widget build(BuildContext context) {
    return  PopupMenuButton<Color>(
      //شكل القائمة المنبثقة
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16)),
        offset: Offset(0, 50),
        tooltip: "Change Color",
        itemBuilder: (context)=>[
          PopupMenuItem(
            enabled: false,
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _colorOption(Colors.white),
                  _colorOption(Colors.pink[100]!),
                  _colorOption(Colors.orange[100]!),
                  _colorOption(Colors.yellow[100]!),
                  _colorOption(Colors.green[100]!),
                  _colorOption(Colors.blue[100]!),
                ],
              ))
        ],
      // 3. شكل الزر نفسه (الذي يظهر في الصفحة)
      child: Obx(() => Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(radius: 10, backgroundColor: controller.selectedNoteColor.value),
            SizedBox(width: 8),
            Icon(Icons.palette_outlined, size: 20, color: Colors.black54),
            SizedBox(width: 4),
            Text("Change Color", style: TextStyle(color: Colors.blue[900], fontWeight: FontWeight.w600)),
          ],
        ),
      )),
    );

  }
}
// Widget دائرة اللون داخل القائمة
Widget _colorOption(Color color) {
  return GestureDetector(
    onTap: () {
      controller.updateNoteColor(color);
      Get.back(); // إغلاق القائمة بعد الاختيار
    },
    child: CircleAvatar(
      backgroundColor: color,
      radius: 15,
      child: controller.selectedNoteColor.value == color
          ? Icon(Icons.check, size: 15, color: Colors.white)
          : null,
    ),
  );
}
