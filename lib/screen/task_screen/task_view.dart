
import 'package:easy_date_timeline/easy_date_timeline.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todoapp/screen/task_screen/element_tasks.dart';
import 'package:todoapp/screen/task_screen/list_date_time.dart';

class TaskView extends StatelessWidget {
  const TaskView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Color(0xffDFECDB),
        child: Column(
          children: [
        ListDateTime(),
            Expanded(
              child: ListView.builder(
                itemCount: 3,
                  itemBuilder:(context, index) {
                   return ElementTasks();
                  },),
            )
         ],
        ),
      ),
    );
  }
}
