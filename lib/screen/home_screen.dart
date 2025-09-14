
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:todoapp/screen/add_task.dart';
import 'package:todoapp/screen/buttom_sheet_task/task_buttom_sheet.dart';
import 'package:todoapp/screen/detailes_screen.dart';
import 'package:todoapp/screen/task_screen/task_view.dart';


class HomeScreen extends StatefulWidget {

  static const routeName='home_screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedindex = 0;

  @override
  Widget build(BuildContext context) {

    return Scaffold(


 appBar: AppBar(
   toolbarHeight: MediaQuery.of(context).size.height/6,
   title: Column(
     mainAxisAlignment: MainAxisAlignment.start,
     children: [
       Align(
         alignment: Alignment.centerLeft,
         child: Text("To Do List"),
       ),
     ],
   ),
 ),
      body: taps[selectedindex],
    floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    floatingActionButton: FloatingActionButton(
      backgroundColor: Colors.blue,
        shape: StadiumBorder(
          side: BorderSide(
            color: Colors.white,
            width: 4
          )
        ),
        onPressed: (){
           addbuttomsheet();
        },
        child: Icon(Icons.add,color: Colors.white,),
    ),
    bottomNavigationBar: BottomAppBar(
      shape: CircularNotchedRectangle(),
      notchMargin: 20,
      child: BottomNavigationBar(
          currentIndex: selectedindex,
          onTap: (index) {
            setState(() {
              selectedindex = index;
            });
          },
          items: [
            BottomNavigationBarItem(
                icon: ImageIcon(
                    AssetImage("assets/images/icon_list.png")
                ),
                label: 'Task'
            ),
            BottomNavigationBarItem(
                icon: ImageIcon(
                    AssetImage("assets/images/icon_settings.png")
                ),
                label:'Setting'
            )
          ]
      ),
    ),
    //
    // bottomNavigationBar: CurvedNavigationBar(
    //   index: selectedindex,
    //     onTap: (value) {
    //
    //       setState(() {
    //         selectedindex=value;
    //       });
    //     },
    //   items:  [
    //     Icon(Icons.list, size: 30),
    //     Icon(Icons.add, size: 30),
    //     Icon(Icons.settings, size: 30),
    //
    //   ],
    //
    // ),
    //

    );

  }

  List<Widget>taps=[
    TaskView(),DetailesScreen()
  ];

  void addbuttomsheet() {
    showModalBottomSheet(

        context: context,
        builder:(context)=>TaskButtomSheet()
    );

  }
}
