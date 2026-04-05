import 'package:flutter/material.dart';

// A flexible implementation of the Holy Grail layout
class HolyGrailFlexible extends StatelessWidget{
  const HolyGrailFlexible({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
            flex: 1,
            child: Container(color: Colors.blue,)),
        Expanded(
            flex: 7,
            child: Row(
          children: [
            Expanded(
                flex: 1,
                child: Container(color: Colors.green,)),
            Expanded(
                flex: 7,
                child: Container(color: Colors.yellow,)),
            Expanded(
                flex: 1,
                child: Container(color: Colors.purple,)),
          ],
        )),
        Expanded(
            flex: 1,
            child: Container(color: Colors.red,)),
      ],
    );
  }

}
