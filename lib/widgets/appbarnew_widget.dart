import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controller/note_controller.dart';
class AppBarNew extends StatelessWidget {
   AppBarNew({super.key,required this.index});
   int index  ;
  TextEditingController txtController = TextEditingController() ;
  final NoteController controller = Get.put(NoteController());

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Container(
      width: width,
      height: height*0.10,
      decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Colors.grey),
          )
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(onPressed: (){Get.back();}, icon: Icon(Icons.arrow_back_outlined,color: Colors.black,)),
          Text("Edit Note ",style: TextStyle(fontWeight: FontWeight.w500,fontSize: 20),),
          MaterialButton(
            minWidth: width*0.20,
            height: height*0.05,
            color: Color(0XFF6366F1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            onPressed: (){
              controller.saveEditedNote(index);
             // controller.editItem(index: index, newTitle: "updated title", newContent: txtController.text);
             Get.back();
             Get.snackbar("نجاح", "تم تعديل النص بنجاح");
            },child: Text("Save",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 16),),),
        ],
      ),
    );
  }
}
