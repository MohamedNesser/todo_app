
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todoapp/firestore/firebase_utils.dart';
import 'package:todoapp/screen/task_screen/element_tasks.dart';
import 'package:todoapp/screen/task_screen/list_date_time.dart';

import '../../app_provider/task_provider.dart';
import '../../firestore/model_fire_store.dart';

class TaskView extends StatefulWidget {
  @override
  State<TaskView> createState() => _TaskViewState();
}

class _TaskViewState extends State<TaskView> {

  @override
  Widget build(BuildContext context) {

    var taskprovider=Provider.of<TaskProvider>(context);

    if(taskprovider.taskelements.isEmpty) {
      taskprovider.getalltasksfromfirestore();
    }
    return Scaffold(
      body: Container(
        color: Color(0xffDFECDB),
        child: Column(
          children: [
        ListDateTime(),
            Expanded(
              child: ListView.builder(
                itemCount:taskprovider.taskelements.length,
                  itemBuilder:(context, index) {
                   return ElementTasks(task:taskprovider. taskelements[index],);
                  },),
            )
         ],
        ),
      ),
    );
  }


}
