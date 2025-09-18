
//create class to connect with firebase
// inside class create method to add element to collection
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todoapp/firestore/model_fire_store.dart';

class FirebaseUtils{

static CollectionReference<Tasks> gettaskscollectio(){
  //that ask firebase if he have collection name tasks if not he wile create collection tasks
 return FirebaseFirestore.instance.collection(Tasks.collectionname).
  withConverter<Tasks>(
    //here we should make model to holde data
      fromFirestore:(snapshot, options) =>Tasks.fromfirestore(snapshot.data()!) ,
      toFirestore:(tasks, options)=> tasks.tofirestore()
  );
}
  static Future<void>addtaskstofireStore(Tasks task){

  var taskscollection =gettaskscollectio();// get collection or create if i don't have collection

  DocumentReference<Tasks>taskdaecref= taskscollection.doc();// to crate decoument
 task.id= taskdaecref.id;// to crate auto id make == id in data
   return  taskdaecref.set(task);
  }
static Future<void> deletetaskfromfirestore(Tasks task)async{

 return await gettaskscollectio().doc(task.id).delete();
}

}