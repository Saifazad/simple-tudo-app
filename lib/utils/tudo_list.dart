import 'package:flutter/material.dart';

import '../constant/constant.dart';

class TudoList extends StatelessWidget {
  const TudoList({
    super.key,
    required this.taskName,
    required this.isCompleted,
    this.onChanged,
    required this.deleteTask
  });
  final String taskName;
  final bool isCompleted;
  final Function(bool?)? onChanged;
  final Function() deleteTask;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: 20, start: 20, end: 20),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.deepPurple,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Checkbox(
              value: isCompleted,
              onChanged: onChanged,
              activeColor: Colors.white,
              checkColor: Colors.black,
              side: BorderSide(color: Colors.white),
            ),
            Text(
              taskName,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                decoration: isCompleted
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
                decorationColor: Colors.white,
                decorationThickness: 2,
              ),
            ),
            Spacer(), // <--- Ye beech ki saari jagah le lega aur Icon ko dhakka de dega
            if (isCompleted == true)
              IconButton(
                onPressed: deleteTask,
                icon: Icon(Icons.delete, color: Colors.white),
              ),
          ],
        ),
      ),
    );
    ;
  }
}
