import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smartnotes/widgets/toggleicon_widget.dart';
import '../controller/note_controller.dart';
class BoxWidget extends StatelessWidget {
   BoxWidget({super.key});
   List<IconData> toggleIcons = [
     Icons.grid_view_rounded, // أيقونة البوكس الأول (index 0)
     Icons.view_list_rounded, // أيقونة البوكس الثاني (index 1)
   ];
  final NoteController controller = Get.put(NoteController());
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return  Container(
      padding: EdgeInsets.all(25.0),
      width: width,
      height: height*0.1,
      decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(color: Colors.grey),
          )

      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
         Obx(()=> Text("${controller.items.length} notes"),),
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.10),
              borderRadius: BorderRadius.circular(15)
            ),
           child: Expanded( child: ListView.builder(
               shrinkWrap: true,
               scrollDirection: Axis.horizontal,
               itemCount: 2,
               itemBuilder: (context, index){
                 return Obx(() => Padding(
                   padding:  EdgeInsets.symmetric(horizontal: 5),//0 ==5
                   child: ToggleIconWidget(icon: toggleIcons[index],
                     isSelected: index==controller.selectedIndex.value?true:false,
                     onTap: () {
                       log(index.toString());
                       controller.selectIndex(selectedIndex: index) ;
                       // switch(controller.selectedIndex.value){
                       //   case 0 : Get.to(GridViewBuilderScreens());
                       //   case 1 : Get.to(ListViewWidget());
                       // }

                     },),
                 ),);
               }
           ),),
            ),


        ],
      ),
    );
  }
}
