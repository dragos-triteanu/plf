import 'package:flutter/material.dart';

// A LayoutBuilder implementation of the Holy Grail layout
class HolyGrailWithLayoutBuilder extends StatelessWidget {
  const HolyGrailWithLayoutBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (BuildContext context, BoxConstraints constraints) {
      final screenHeight = constraints.maxHeight;
      final screenWidth = constraints.maxWidth;

      final headerHeight = 64.0;
      final footerHeight = 64.0;
      final leftWidth = 64.0;
      final rightWidth = 64.0;

      final contentHeight = screenHeight - headerHeight - footerHeight;
      final contentWidth = screenWidth - leftWidth - rightWidth;

      return Column(
        children: [
          Container(height: headerHeight, width: screenWidth, color: Colors.blue),
          Row(
            children: [
              Container(height: contentHeight, width: leftWidth, color: Colors.green),
              Container(height: contentHeight, width: contentWidth, color: Colors.yellow),
              Container(height: contentHeight, width: rightWidth, color: Colors.purple),
            ],
          ),
          Container(height: footerHeight, width: screenWidth, color: Colors.red),
        ],
      );
    },);
  }
}
