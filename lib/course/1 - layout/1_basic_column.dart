import 'package:flutter/material.dart';

class BasicColumn extends StatelessWidget{
  const BasicColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(height: 100, width: 100, color: Colors.blue,),
        Container(height: 100, width: 100, color: Colors.yellow,),
        Container(height: 100, width: 100, color: Colors.red,),
      ],
    );
  }

}
