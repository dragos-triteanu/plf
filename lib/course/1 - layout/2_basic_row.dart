import 'package:flutter/material.dart';

class BasicRow extends StatelessWidget{
  const BasicRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(height: 100, width: 100,color: Colors.blue),
        Container(height: 100, width: 100,color: Colors.yellow),
        Container(height: 100, width: 100,color: Colors.red),
      ],
    );
  }

}
