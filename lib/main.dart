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
        body: ListView(
          scrollDirection: Axis.horizontal,
          children: [
            //1st box
            Container(
              height: 350,
              width: 350,
              color: Colors.blueGrey,
            ),

            //2nd box
            Container(
              height: 350,
              width: 350,
              color: Colors.blueGrey[400],
            ),

            //3rd box
            Container(
              height: 350,
              width: 350,
              color: Colors.blueGrey[200],
            ),
          ],
        )
      ),
    );
  }

}
