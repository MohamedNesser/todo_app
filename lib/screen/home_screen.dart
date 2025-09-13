
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const routeName='home_screen';
  @override
  Widget build(BuildContext context) {
    return Scaffold(


 appBar: PreferredSize(

        preferredSize: Size.fromHeight(MediaQuery.of(context).size.height/6),
        child: AppBar(
          title: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text("To Do List"),
            ],
          ),
        ),
 ),

      body: Stack(
        children: [
         Container(
            width: double.infinity,
            height: double.infinity,
            color: Color(0xffDFECDB),
          ),

        ],
      ),

    bottomNavigationBar: CurvedNavigationBar(
      items:  [
        Icon(Icons.list, size: 30),
        Icon(Icons.add, size: 30),
        Icon(Icons.settings, size: 30),

      ],

    ),
    );

  }
}
