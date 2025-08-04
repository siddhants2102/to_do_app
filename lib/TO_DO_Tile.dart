import 'package:flutter/material.dart';

class TDtile extends StatelessWidget {

  final String task_name;
  final bool task_completed;
  Function(bool?)? onChanged;

  TDtile({super.key,
  required this.task_name,
  required this.task_completed,
  required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25,right: 25,top: 25),
      child: Container(
          padding: const EdgeInsets.all(20.0),
          decoration: BoxDecoration(
              color:Colors.deepOrange[200],
              borderRadius: BorderRadius.circular(20)
          ),
          child: Row(
            children: [
              Checkbox(
                  value: task_completed,
                  onChanged: onChanged,
                  activeColor: Colors.deepOrange[400],
              ),
              Text(
                task_name,
                style: TextStyle(
                    decoration: task_completed ?
                                TextDecoration.lineThrough :
                                TextDecoration.none
                ),
              ),
            ],
          ),

      ),
    );
  }
}
