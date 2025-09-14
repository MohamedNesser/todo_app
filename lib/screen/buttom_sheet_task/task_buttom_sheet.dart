

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TaskButtomSheet extends StatefulWidget {

  @override
  State<TaskButtomSheet> createState() => _TaskButtomSheetState();
}

class _TaskButtomSheetState extends State<TaskButtomSheet> {
  var formKey = GlobalKey<FormState>();
  var selecttime=DateTime.now();
  @override
  Widget build(BuildContext context) {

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
                      if (formKey.currentState?.validate()==true) {

                      }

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

}

