import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../controller/note_controller.dart';
import 'editnote_screens.dart';
class GridViewBuilderScreens extends StatefulWidget {
   GridViewBuilderScreens({super.key});
  final NoteController controller = Get.find<NoteController>();
  @override
  State<GridViewBuilderScreens> createState() => _GridViewBuilderScreensState();
}

class _GridViewBuilderScreensState extends State<GridViewBuilderScreens> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return  Obx(()=>GridView.builder(
        padding: EdgeInsets.all(15),
        itemCount: controller.items.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.8,
        ),
        itemBuilder: (context,index){
          var note = controller.items[index];
          return  Container(
            padding: EdgeInsets.all(25.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Color(note.colorValue),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(note.content,
                  maxLines: 4,
                  // 2. إظهار نقاط (...) في نهاية النص إذا كان طويلاً جداً
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.black,fontSize: 16,fontWeight: FontWeight.w500),),
                // SizedBox(height: height*0.01,),
                // Text("This is first note!"),
                SizedBox(height: height*0.05,),
                Divider(color: Colors.white,height: height*0.01,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("1/19/2026",style: TextStyle(fontSize: 11),),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Get.to(EditNote(index: index,)),
                          child: Icon(Icons.edit_calendar_outlined, size: 18, color: Colors.grey[700]),
                        ),
                        SizedBox(width: 8), // مسافة بسيطة بين الأيقونتين
                        GestureDetector(
                          onTap: () {
                            controller.deleteItems(index);
                            Get.snackbar("تنبيه", "تم حذف العنصر بنجاح",
                                snackPosition: SnackPosition.BOTTOM);
                          },
                          child: Icon(Icons.delete, size: 18, color: Colors.red),
                        ),
                      ],

                    ),
                  ],
                ),
              ],
            ),

          );
          // return Container(
          //   color: Colors.blue,
          //   child: Center(child: Text("Item $index")),
          // );
        }));
  }
}
