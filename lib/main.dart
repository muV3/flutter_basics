import 'package:flutter/material.dart';
import 'package:masterclass_1/pages/first_page.dart';
import 'package:masterclass_1/pages/home_page.dart';
import 'package:masterclass_1/pages/settings_page.dart';

void main() {
  runApp(MyApp());
}

 class MyApp extends StatelessWidget {
  MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FirstPage(),
      routes: {
        '/homepage': (context) => HomePage(),
        '/firstpage': (context) => FirstPage(),
        '/settingspage': (context) => SettingsPage(),
      },  
    );
  }

}
