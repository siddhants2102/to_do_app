import 'package:flutter/material.dart';
import 'package:to_do_app/Buttons.dart';

class MyDialogBox extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback toSave;
  final VoidCallback toCancel;

   MyDialogBox({
    super.key,
    required this.controller,
    required this.toSave,
    required this.toCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.cyanAccent[100],
      content: Container(
        height: 150,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter Text:-",
              ),
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
            MyButton(heading:'Save',onPressed: toSave),
            const SizedBox(width: 40,),
            MyButton(heading:'Cancel',onPressed: toCancel),
            ],)
          ],),
        ),
    );
  }
}


