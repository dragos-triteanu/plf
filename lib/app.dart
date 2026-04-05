import 'package:flutter/material.dart';
import 'package:plf/course/1%20-%20layout/4_holy_grail_flexible.dart';
import 'package:plf/course/1%20-%20layout/6_holy_grail_adaptive.dart';
import 'package:plf/course/1%20-%20layout/7_lists_and_grids.dart';
import 'package:plf/course/1%20-%20layout/8_layout_example.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'PLF', home: HolyGrailFlexible());
  }
}
