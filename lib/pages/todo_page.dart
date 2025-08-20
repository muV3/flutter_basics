import 'package:flutter/material.dart';

class ToDoPage extends StatefulWidget {
  const ToDoPage({super.key});

  @override
  State<ToDoPage> createState() => _ToDoPageState();
}

class _ToDoPageState extends State<ToDoPage> {
  
  TextEditingController _controller = TextEditingController();

  String greetingMessage = "";

  void greetUser(){
    String userName = _controller.text;
    setState(() {
      greetingMessage = "Hello, ${userName}!";
    }
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //greeting message
              Text(
                greetingMessage,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 20),

              TextField(
                controller: _controller,
                decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter your name",
                ),
              ),
          
              ElevatedButton(
                onPressed: greetUser,
                child: Text("Tap")
                )
            ],
          ),
        ),
      ),
    );
  }
}