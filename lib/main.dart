import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
 class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blueGrey[300],
        appBar: AppBar(
          title: Text("App Bar",
          style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.blueGrey[600],
          elevation: 0,
          leading: IconButton(onPressed: (){}, icon: Icon(Icons.menu, color: Colors.white)),
          actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.logout, color: Colors.white))
          ],
          centerTitle: true,
        ),
        body: Center(
          child: Container(
            height: 300,
            width: 300,
            decoration: BoxDecoration(
              color: Colors.blueGrey[600],
              // Round the the corners
              borderRadius: BorderRadius.circular(25),  
            ),
            padding: const EdgeInsets.all(20),
            child: Icon(
              Icons.access_alarm,
              color: Colors.white,
              size: 64,
              )
          ),
        ),
      ),
    );
  }

}
