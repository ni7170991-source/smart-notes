import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smartnotes/screens/editnote_screens.dart';
import '../controller/note_controller.dart';
class ListViewWidget extends StatelessWidget {
   ListViewWidget({super.key});
   final NoteController controller = Get.find<NoteController>();
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Container(
      // color: Colors.amber,
      child: Obx(
        () =>  ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 10),
          itemCount: controller.items.length,
          itemBuilder:(context,index){
            var currentNote = controller.items[index];
            return  Container(
              margin: EdgeInsets.symmetric(vertical: 8.0,horizontal: 20.0),
              width: width,
              // height: height*0.25,
              padding: EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Color(currentNote.colorValue),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(currentNote.content,
                    maxLines: 4,
                    // 2. إظهار نقاط (...) في نهاية النص إذا كان طويلاً جداً
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.black,fontSize: 16,fontWeight: FontWeight.w500),),
                  SizedBox(height: height*0.01,),

                  Divider(color: Colors.white,height: height*0.01,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("1/19/2026"),
                      Row(
                        children: [
                          IconButton(
                              color: Colors.grey,
                              onPressed: (){
                                Get.to(EditNote(index: index,));
                              }, icon: Icon(Icons.edit_calendar_outlined)),
                          IconButton (
                              color: Colors.red,
                              onPressed: (){
                                controller.deleteItems(index);
                                 Get.snackbar("تنبيه", "تم حذف العنصر بنجاح",
                                snackPosition: SnackPosition.BOTTOM);
                              }, icon: Icon(Icons.delete)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

            );
        } ,



        ),
      ),
    );
  }
}
