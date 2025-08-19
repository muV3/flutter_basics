import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Second Page'),
        backgroundColor: Colors.amber[200],
        centerTitle: true,
      ),
      body: Center(
        child: ElevatedButton(
          child: Text('Go Back to First Page'),
          onPressed: () {
            Navigator.pushNamed(context, '/firstpage');
          },
        ),
      ),
    );
  }
}