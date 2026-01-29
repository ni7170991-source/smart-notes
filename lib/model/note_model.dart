class NoteModel {
  String title;
  String content;
  int colorValue; // نخزن اللون كـ int (قيمة ARGB) لسهولة الحفظ

  NoteModel({required this.title, required this.content, required this.colorValue});
}