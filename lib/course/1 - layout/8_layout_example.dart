import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// An implementation of an adaptive holy grail
class LayoutExample extends StatelessWidget {
  final List<Map<String, String>> demoItems = [
    {
      "image": "https://images.unsplash.com/photo-1506744038136-46273834b3fb",
      "title": "Mountain View",
      "description": "A peaceful landscape captured in nature.",
    },
    {
      "image": "https://images.unsplash.com/photo-1501785888041-af3ef285b470",
      "title": "Forest Path",
      "description": "A quiet trail through dense greenery.",
    },
    {
      "image": "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee",
      "title": "Desert Dunes",
      "description": "Golden sands shaped by the wind.",
    },
    {
      "image": "https://images.unsplash.com/photo-1441974231531-c6227db76b6e",
      "title": "Misty Forest",
      "description": "Fog rolling through tall trees.",
    },
    {
      "image": "https://images.unsplash.com/photo-1507525428034-b723cf961d3e",
      "title": "Ocean Waves",
      "description": "Waves crashing along the shore.",
    },
    {
      "image": "https://images.unsplash.com/photo-1519681393784-d120267933ba",
      "title": "Snowy Peaks",
      "description": "Mountains covered in fresh snow.",
    },
    {
      "image": "https://images.unsplash.com/photo-1500534314209-a25ddb2bd429",
      "title": "Sunset Glow",
      "description": "Warm colors fading into the horizon.",
    },
    {
      "image": "https://images.unsplash.com/photo-1504384308090-c894fdcc538d",
      "title": "Tech Workspace",
      "description": "A modern setup for productivity.",
    },
    {
      "image": "https://images.unsplash.com/photo-1518770660439-4636190af475",
      "title": "Night Coding",
      "description": "Late-night development session.",
    },
    {
      "image": "https://images.unsplash.com/photo-1522202176988-66273c2fd55f",
      "title": "Team Work",
      "description": "Collaboration in action.",
    },
    {
      "image": "https://images.unsplash.com/photo-1492724441997-5dc865305da7",
      "title": "Coffee Break",
      "description": "A moment to recharge.",
    },
    {
      "image": "https://images.unsplash.com/photo-1519125323398-675f0ddb6308",
      "title": "Creative Desk",
      "description": "Ideas come to life here.",
    },
    {
      "image": "https://images.unsplash.com/photo-1503602642458-232111445657",
      "title": "Architecture",
      "description": "Lines and symmetry in design.",
    },
    {
      "image": "https://images.unsplash.com/photo-1482192596544-9eb780fc7f66",
      "title": "Bridge View",
      "description": "A path connecting two worlds.",
    },
    {
      "image": "https://images.unsplash.com/photo-1500534623283-312aade485b7",
      "title": "Wild Nature",
      "description": "Untouched beauty of the outdoors.",
    },
    {
      "image": "https://images.unsplash.com/photo-1504384308090-c894fdcc538d",
      "title": "Minimal Setup",
      "description": "Clean and distraction-free workspace.",
    },
    {
      "image": "https://images.unsplash.com/photo-1492724441997-5dc865305da7",
      "title": "Morning Coffee",
      "description": "Start your day right.",
    },
    {
      "image": "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee",
      "title": "Endless Desert",
      "description": "Vast and quiet landscapes.",
    },
  ];

  LayoutExample({super.key});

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
      body: _buildMobileLayout(),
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

  ListView _buildMobileLayout() {
    return ListView.builder(
      itemCount: demoItems.length,
      itemBuilder: (context, index) {
        return _buildDemoCard(index);
      },
    );
  }

  Card _buildDemoCard(int index) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.all(Radius.circular(16)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 150,
            child: Image.network(demoItems[index]['image']!, fit: BoxFit.cover),
          ),
          Container(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  demoItems[index]['title']!,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  demoItems[index]['description']!,
                  style: TextStyle(fontWeight: FontWeight.normal),
                ),
              ],
            ),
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
      body: _buildMobileLayout(),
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
          ? _buildMobileLayout()
          : Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Stack(
                    children: [
                      ListView.separated(
                        itemBuilder: (context,index){
                          return Material(
                            elevation: 1,
                            child: ListTile(
                              leading: Icon(Icons.sunny),
                              title: Text("Tile $index"),
                            ),
                          );
                        },
                        separatorBuilder: (context, index){
                          return SizedBox(height: 8,);
                        },
                        itemCount: 30,
                      ),
                      Positioned(
                          bottom: 50,
                          right: 10,
                          child: FloatingActionButton(onPressed: (){}, child: Icon(Icons.add),))
                    ],
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 250,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      childAspectRatio: .6,
                    ),
                    itemBuilder: (context, index) {
                      return _buildDemoCard(index);
                    },
                  ),
                ),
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
