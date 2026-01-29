import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smartnotes/screens/gridviewbuilder_screens.dart';
import 'package:smartnotes/widgets/appbar_widget.dart';
import 'package:smartnotes/widgets/box_widget.dart';
import 'package:smartnotes/widgets/card_widget.dart';
import 'package:smartnotes/widgets/floatingbutton_widget.dart';
import 'package:smartnotes/widgets/search_widget.dart';
import '../controller/note_controller.dart';
class HomepageScreens extends StatefulWidget {
  const HomepageScreens({super.key});

  @override
  State<HomepageScreens> createState() => _HomepageScreensState();
}

class _HomepageScreensState extends State<HomepageScreens> {

  final NoteController controller = Get.put(NoteController());
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      floatingActionButton:FloatingButtonWidget(),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: width,
              height: height*0.2,
              padding: const EdgeInsets.all(25.0),
              decoration: const BoxDecoration(
                color: Color(0XFF6366F1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                AppbarWidget(),
                  SizedBox(height: height*0.01,),
                  SearchWidget(),
                ],
              ),
            ),
            BoxWidget(),
            Expanded(child:Obx((){
              return controller.selectedIndex.value == 0
                  ? GridViewBuilderScreens(): ListViewWidget();
            }), )
          ],
        ),
      ),

    );
  }
}
// padding: EdgeInsets.symmetric(horizontal: width * 0.056, vertical: height * 0.02),