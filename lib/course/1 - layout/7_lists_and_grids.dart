import 'package:flutter/material.dart';

class ListsAndGrids extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lists and Grids')),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: 50,
              separatorBuilder: (context, index) {
                return SizedBox(height: 8);
              },
              itemBuilder: (context, index) {
                return Material(
                  elevation: 1,
                  child: ListTile(
                    leading: Icon(Icons.sunny),
                    title: Text("Tile $index"),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: GridView.builder(
              itemCount: 50,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                return Material(
                  elevation: 1,
                  child: Center(child: Text("Tile $index")),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
