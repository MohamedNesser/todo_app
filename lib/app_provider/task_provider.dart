


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:todoapp/firestore/firebase_utils.dart';

import '../firestore/model_fire_store.dart';

class TaskProvider extends ChangeNotifier{

  List<Tasks> taskelements=[];
  DateTime selectdate=DateTime.now();
  // create funtion to get data from firestore
  void getalltasksfromfirestore()async{
    //collcetion => documents =>data
    //here we call getcollection to acsess method get
    //here data has get QuerySnapshot<Tasks> and for acsess i ned to convert to list<task> to acsess data
    QuerySnapshot<Tasks> querySnapshot=  await FirebaseUtils.gettaskscollectio().get();
    // here will convert QuerySnapshot<Tasks> to list <task>
    taskelements=  querySnapshot.docs.map((doc){
      return doc.data();
    }).toList();


    taskelements= taskelements.where((task) {
      //if day and month and year == select time make true
      if(selectdate.day==task.selectdatatime.day&&
          selectdate.month==task.selectdatatime.month&&
          selectdate.year==task.selectdatatime.year
      )
      return true;
      {
        return false;

      }
    },).toList( );
    notifyListeners();

    taskelements.sort((Tasks task1,Tasks task2){

      return task1.selectdatatime.compareTo(task2.selectdatatime);
    });


  }

  void changeselectdate(DateTime newselectdate){
    selectdate=newselectdate;
    getalltasksfromfirestore();
    notifyListeners();
  }



}