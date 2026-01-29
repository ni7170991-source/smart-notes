import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class NoteEditController extends GetxController {
  // المتغير الذي سيخزن النص المكتوب
  RxString savedText = "".obs;

  // تعريف أداة التخزين
  final box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    // عند تشغيل الـ Controller، نقرأ النص المحفوظ مسبقاً (إن وجد)
    String? storedText = box.read('user_note');
    if (storedText != null) {
      savedText.value = storedText;
    }
  }

  // دالة لحفظ النص الجديد
  void updateAndSaveNote(String text) {
    savedText.value = text; // تحديث القيمة في الواجهة
    box.write('user_note', text); // حفظ القيمة في ذاكرة الهاتف
  }
}