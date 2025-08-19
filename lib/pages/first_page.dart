import 'package:flutter/material.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('First Page'),
        backgroundColor: Colors.amber[200],
        centerTitle: true,
      ),
      drawer: Drawer(
        backgroundColor: Colors.amber[100],
        child: Column(
          children: [
            DrawerHeader(
              child: Icon(Icons.abc_rounded, size: 100, color: Colors.black), 
            ),
            ListTile(
              leading: Icon(Icons.arrow_forward_ios),
              title: Text('H O M E', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              onTap: () {
                Navigator.pop(context); // Close the drawer
                Navigator.pushNamed(context, '/homepage');
              },
            ),
            ListTile(
              leading: Icon(Icons.arrow_forward_ios),
              title: Text('S E T T I N G S', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              onTap: () {
                Navigator.pop(context); // Close the drawer
                Navigator.pushNamed(context, '/settingspage');
              },
            ),
          ],
        ),
      ),
    );
  }
}