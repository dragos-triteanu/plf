import 'package:flutter/material.dart';

// An implementation of a holy grail with a scaffold
class HolyGrailWithScaffold extends StatelessWidget {
  const HolyGrailWithScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Header'),
        actions: [
          PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(child: Text('Action 1')),
              PopupMenuItem(child: Text('Action 2')),
              PopupMenuItem(child: Text('Action 3')),
            ],
          ),
        ],
      ),
      body: Container(color: Colors.blue),
      floatingActionButton: FloatingActionButton(
        onPressed: () => {},
        child: Icon(Icons.add),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.house), label: 'One'),
          BottomNavigationBarItem(icon: Icon(Icons.business), label: 'Two'),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'Three',
          ),
        ],
      ),
    );
  }
}
