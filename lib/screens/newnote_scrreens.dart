import 'package:flutter/material.dart';
import 'package:smartnotes/widgets/appbarnew_widget.dart';
class NewNote extends StatefulWidget {
  int index;
   NewNote({super.key,required this.index});

  @override
  State<NewNote> createState() => _NewNoteState();
}

class _NewNoteState extends State<NewNote> {
  get index => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: SingleChildScrollView(
        child: Column(
          children: [
            AppBarNew(index:index),
          ],
        ),
      )),
    );
  }
}
