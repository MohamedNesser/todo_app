

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todoapp/app_provider/task_provider.dart';
import 'package:todoapp/firestore/firebase_utils.dart';
import 'package:todoapp/firestore/model_fire_store.dart';

class TaskButtomSheet extends StatefulWidget {

  @override
  State<TaskButtomSheet> createState() => _TaskButtomSheetState();
}

class _TaskButtomSheetState extends State<TaskButtomSheet> {
  var formKey = GlobalKey<FormState>();
  var selecttime=DateTime.now();
  // crate element to pass to firebase
  String title='';
  String desc='';
late TaskProvider taskProvider;
  @override
  Widget build(BuildContext context) {
    taskProvider=Provider.of<TaskProvider>(context);
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(12),
      child: Column(
        children: [
          Text("Add new Task",style: TextStyle(
            fontSize: 18
          ),
          ),

          Form(
            key: formKey,
              child:Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: 'title  your task'
                    ),
                    onChanged: (text){
                      title=text;
                    },
                    validator:(texttitle){
                      if(texttitle==null||texttitle.isEmpty){
                        return "please enter your title task";
                      }
                      return null;
                    } ,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    onChanged: (text){
                      desc=text;
                    },
                    validator:(textcontent){
                      if(textcontent==null||textcontent.isEmpty){
                        return"please enter your content task";
                      }
                      return null;

                    } ,
                    decoration: InputDecoration(
                        hintText: 'enter your task'
                    ),
                    maxLines: 4,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text("Select time"
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(child: InkWell(
                        onTap: (){
                          showklander();
                        },
                        child: Text(
                          "${selecttime.day}/${selecttime.month}/${selecttime.year}",
                          textAlign: TextAlign.center,))),
                  ),
                  Center(
                    child: ElevatedButton(onPressed: (){

                      addtask();


                    },
                        child:Text("Add Task"),
                      style: ButtonStyle(

                      ),
                    ),
                  )
                ],
              ) )
        ],
      ),
    );
  }

  void showklander() async{

  var chosentime=await  showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(Duration(
          days: 365
        )));
  selecttime=chosentime ??selecttime;
  setState(() {

  });
  }

  void addtask() {

    if (formKey.currentState?.validate()==true) {
      Tasks task =Tasks(
          title: title,
          description: desc,
          selectdatatime: selecttime
      );
      FirebaseUtils.addtaskstofireStore(task).
      timeout(Duration(seconds: 2),onTimeout: (){
        print("task add sacssefule");
      });
      taskProvider.getalltasksfromfirestore();
      Navigator.pop(context);
    }
  }

}

