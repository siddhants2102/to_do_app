import 'package:flutter/material.dart';
import 'package:to_do_app/DialogBox.dart';
import 'package:to_do_app/TO_DO_Tile.dart';


class MyHomePage extends StatefulWidget {
   MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _controller=TextEditingController();
  List to_do_list=[
    ['Do Exercise.',false],
    ['Watch Movie',true],

  ];

  void checkBoxChanged(bool? value,int index){
    setState(
            (){
            to_do_list[index][1] = !to_do_list[index][1];
      }
    );
  }
  void saveTask() {
    setState(() {
      if(_controller.text.length>0){
      to_do_list.add([_controller.text, false]);
      _controller.clear();
      } // Clear input after saving
    });
  }


  void createNewTask(){
    showDialog(
      context: context,
      builder: (context){
        return MyDialogBox(
          controller: _controller,
          toSave: () {
            saveTask();
            Navigator.of(context).pop();
          },
          toCancel: () { Navigator.of(context).pop();},
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(
        title: Text('TO-DO APP'),
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: to_do_list.length,
        itemBuilder: (context,index){
          return TDtile(
            task_name: to_do_list[index][0],
            task_completed: to_do_list[index][1],
            onChanged: (value) => checkBoxChanged(value,index),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: createNewTask,
          backgroundColor: Colors.yellow[700],
        child: Icon(Icons.add),
      ),
    );
  }
}