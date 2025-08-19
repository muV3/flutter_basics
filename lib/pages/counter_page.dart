import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {

  // variable
  int _counter = 0;

  // method
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  void _showResetDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Center(child: Text("Reset Counter")),
          content: Text("Are you sure you want to reset the counter?"),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    "Cancel",
                    style: TextStyle(fontSize: 20),),
                ),
                TextButton(
                  onPressed: () {
                    _resetCounter();
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    "Reset",
                    style: TextStyle(fontSize: 20, color: Colors.red),
                    ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  // UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // message
            Text("You pushed the button this many times:"),
            
            // counter value
            Text(_counter.toString(),
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              ),
            ),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // reset button
                ElevatedButton(
                  onPressed: _showResetDialog,
                  child: Icon(Icons.settings_backup_restore_rounded, size: 30, color: Colors.red),
                ),
                
                SizedBox(width: 20), // spacing
                
                // increment button
                ElevatedButton(
                  onPressed: _incrementCounter,
                  child: Icon(Icons.add, size: 30, color: Colors.green),
                ),

              ],
            ),
          ],
        ),
      ),
    );
  }
}