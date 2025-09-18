
//create model tasks
class Tasks{
 static const String collectionname='Tasks';
  String id;
  String title;
  String description;
  DateTime selectdatatime;
  bool isdone;

  Tasks({this.id='',
    required this.title,
    required this.description,required this.selectdatatime,this.isdone=false});

  //to conenct with firebase
// create model of json to pass to firebase
//using (:this) here to make call constractor from data
  Tasks.fromfirestore(Map<String,dynamic>data):this(

    id:data['id'] as String ,
    description:data['description']as String ,
    title: data['title'] as String,
      selectdatatime:DateTime.fromMillisecondsSinceEpoch(data['selectdatatime']) ,
      isdone:data['isdone'] as bool

  );




//create model to reade file json to app


    Map<String,dynamic>tofirestore(){
        return{
          "id":id,
          "title":title,
          "description":description,
          "selectdatatime":selectdatatime.millisecondsSinceEpoch,//here we wont to convert to int
          "isdone":isdone
        };
      }
}