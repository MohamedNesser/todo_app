


import 'package:flutter/material.dart';

class ElementTasks extends StatelessWidget {
  const ElementTasks({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(

      margin: EdgeInsets.all(15),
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
              Text("play pasketball"),
              Text("22/5/2005")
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
    );
  }
}
