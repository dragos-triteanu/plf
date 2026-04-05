import 'package:flutter/material.dart';

// Basic container with alignment and stacking
class BasicContainer extends StatelessWidget {
  const BasicContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          color: Colors.yellow,
          child: Center(
            child: Container(width: 100, height: 100, color: Colors.blue),
          ),
        ),
        Positioned(
            top: 400,
            left: 120,
            child: Container(color: Colors.red, width: 50, height: 50,)),
        Positioned(
            top: 400,
            left: 200,
            child: Container(color: Colors.green, width: 30, height: 30,))
      ],
    );
  }
}
