import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/note_model.dart';

class NoteController extends GetxController {
  RxBool isSelected = false.obs;
  RxList<NoteModel> items = <NoteModel>[].obs;
RxInt selectedIndex = 0.obs ;
  Rx<Color> selectedNoteColor = Colors.white.obs;
  // متغير مؤقت لحفظ النص الذي يتم كتابته حالياً
  String currentTextUpdating = "";

  // void updateNote(int index, String newContent) {
  //   items[index].content = newContent;
  //   items.refresh(); // ضروري جداً لتحديث الواجهة (Obx)
  // }

  void addItem({required String title, required String content}) {
    items.add(NoteModel(
      title: title,
      content: content,
      colorValue: selectedNoteColor.value.value, // تخزين قيمة اللون كـ int
    ));
    log('تمت إضافة ملاحظة جديدة بلون: ${selectedNoteColor.value}');

    // اختيارياً: إعادة اللون للأبيض بعد الحفظ ليصبح جاهزاً للملاحظة التالية
    selectedNoteColor.value = Colors.white;
  }
  // 2. حفظ التعديلات على ملاحظة موجودة
  void saveEditedNote(int index) {
    if (index >= 0 && index < items.length) {
      items[index] = NoteModel(
        title: items[index].title, // نحافظ على العنوان القديم
        content: currentTextUpdating, // نأخذ النص الجديد من المتغير المؤقت
        colorValue: selectedNoteColor.value.value, // نأخذ اللون المختار حالياً
      );
      items.refresh(); // تحديث الواجهات المرتبطة بـ Obx
      Get.back(); // العودة للصفحة السابقة
      Get.snackbar("تنبيه", "تم تحديث الملاحظة بنجاح",
          snackPosition: SnackPosition.BOTTOM);
    }
  }
  // 4. دالة التعديل (تحتاج تحديث لتعمل مع الموديل)
  void editItem({required int index, required String newTitle, required String newContent}) {
    items[index] = NoteModel(
      title: newTitle,
      content: newContent,
      colorValue: selectedNoteColor.value.value,
    );
  }
void selectIndex({required int selectedIndex}){
  this.selectedIndex.value = selectedIndex ;
}
  void toggleSelected({required bool isSelected}) {
  log('$isSelected') ;
    this.isSelected.value = isSelected;
  }
  // دالة لتغيير اللون
  void updateNoteColor(Color color) {
    selectedNoteColor.value=color;
  }
  // 2. تحديث دالة الحذف لتستخدم removeAt لضمان حذف العنصر الصحيح
  void deleteItems(int index) {
    if (index >= 0 && index < items.length) {
      items.removeAt(index);
    }
  }
}


