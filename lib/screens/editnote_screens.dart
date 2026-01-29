import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smartnotes/widgets/appbarnew_widget.dart';
import 'package:smartnotes/widgets/color_picker_widget.dart';
import 'package:smartnotes/widgets/textfildadd_widget.dart';

import '../controller/note_controller.dart';
import '../widgets/bottombar_widget.dart';
class EditNote extends StatelessWidget {
  int index;
   EditNote({super.key,required this.index});
  final NoteController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    // تجهيز النص الحالي عند فتح الصفحة
    controller.currentTextUpdating = controller.items[index].content;
    // تحديث لون الملاحظة في الـ picker ليكون نفس لون الملاحظة الحالية
    controller.selectedNoteColor.value = Color(controller.items[index].colorValue);
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      bottomNavigationBar:BottomBarWidget(),
      body: SafeArea(child: SingleChildScrollView(
        child: Column(
          children: [
            AppBarNew(index: index),
            SizedBox(height: 10,),
            ColorPickerWidget(),
            TextAdd(initialText: controller.items[index].content,)
          ],
        ),
      )),
    );
  }
}
TextEditingController txtController = TextEditingController() ;
final NoteController controller = Get.put(NoteController());
