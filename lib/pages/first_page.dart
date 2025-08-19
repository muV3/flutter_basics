import 'package:flutter/material.dart';
import 'package:masterclass_1/pages/second_page.dart';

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
      body: Center(
        child: ElevatedButton(
          child: Text('Go to Second Page'),
          onPressed: (){
            Navigator.pushNamed(context, '/secondpage');
          },
        ),
      ),
    );
  }
}