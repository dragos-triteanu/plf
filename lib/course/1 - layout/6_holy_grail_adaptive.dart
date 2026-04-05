import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// An implementation of an adaptive holy grail
class HolyGrailAdaptive extends StatelessWidget {
  const HolyGrailAdaptive({super.key});

  @override
  Widget build(BuildContext context) {
    final isWeb = kIsWeb;

    if (isWeb) {
      return _buildWebLayout(context);
    } else {
      final isIos = Platform.isIOS;

      return isIos ? _buildIOSLayout() : _buildAndroidLayout();
    }
  }

  Scaffold _buildIOSLayout() {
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
      body: Container(
        color: Colors.blue,
        padding: EdgeInsets.all(16),
      ),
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

  Scaffold _buildAndroidLayout() {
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
      drawer: Drawer(
        child: ListView(
          children: [
            ListTile(leading: Icon(Icons.house), title: Text('One')),
            ListTile(leading: Icon(Icons.business), title: Text('Two')),
            ListTile(leading: Icon(Icons.account_circle), title: Text('Three')),
          ],
        ),
      ),
      body: Container(color: Colors.blue),
      floatingActionButton: FloatingActionButton(
        onPressed: () => {},
        child: Icon(Icons.add),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
    );
  }

  Scaffold _buildWebLayout(BuildContext context) {
    final isMobileResolution = MediaQuery.of(context).size.width < 600;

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
      body: isMobileResolution
          ? Container(color: Colors.blue)
          : Row(
              children: [
                Expanded(flex: 1, child: Container(color: Colors.blue)),
                Expanded(flex: 5, child: Container(color: Colors.yellow)),
                Expanded(flex: 1, child: Container(color: Colors.red)),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => {},
        child: Icon(Icons.add),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            ListTile(leading: Icon(Icons.house), title: Text('One')),
            ListTile(leading: Icon(Icons.business), title: Text('Two')),
            ListTile(leading: Icon(Icons.account_circle), title: Text('Three')),
          ],
        ),
      ),
    );
  }
}
