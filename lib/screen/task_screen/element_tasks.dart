


import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';
import 'package:todoapp/app_provider/task_provider.dart';
import 'package:todoapp/firestore/firebase_utils.dart';
import 'package:todoapp/firestore/model_fire_store.dart';

class ElementTasks extends StatelessWidget {
    Tasks task;
    ElementTasks({required this.task});
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<TaskProvider>(context);
    return Container(
      margin: EdgeInsets.all(15),

      child: Slidable(

        // The start action pane is the one at the left or the top side.
        startActionPane: ActionPane(

          extentRatio: 0.25,
          // A motion is a widget used to control how the pane animates.
          motion: const DrawerMotion(),

          // A pane can dismiss the Slidable.

          children:  [
            // A SlidableAction can have an icon and/or a label.
            SlidableAction(
              onPressed: (contxt){
                FirebaseUtils.deletetaskfromfirestore(task).timeout(
                  Duration(seconds: 1),
                  onTimeout: (){
                    print("task is deleted");
                    provider.getalltasksfromfirestore();
                  }
                );
              },
              backgroundColor: Color(0xFFFE4A49),
              foregroundColor: Colors.white,
              icon: Icons.delete,
              label: 'Delete',
            ),

          ],
        ),

        child: Container(

          decoration: BoxDecoration(
              color: Colors.white,

              borderRadius: BorderRadius.circular(20)
          ),
          height: 100,

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,

            children: [
              Container(
                margin: EdgeInsets.all(8),
                height: 60,
                width: 8,
                color: Colors.blue,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(task.title),
                  Text(task.description),

                  Text('${task.selectdatatime}')
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.blue
                ),
                child: Icon(Icons.check,color: Colors.white,),
              )
            ],
          ),
        ),
      ),
    );
  }
}
