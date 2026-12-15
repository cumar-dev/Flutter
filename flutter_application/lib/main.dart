import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "Home page", home: Home());
  }
}

class Home extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigoAccent,
      appBar: AppBar(title: Text("student profile")),
      body: Container(
        color: Colors.orange,
        child: Row(
          children: [
            Expanded(
              child: Container(
                color: Colors.blue,
                height: double.infinity,
                child: Center(child: Text("Hello world")),
              ),
            ),
            Expanded(
              child: Container(
                color: Colors.grey,
                height: double.infinity,
                child: Center(child: Text("Hello world")),
              ),
            ),
            Expanded(
              child: Container(
                color: Colors.green,
                height: double.infinity,
                child: Center(
                  child: Text(
                    "Hello world",
                    style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),

            Expanded(
              child: Container(
                color: Colors.red,
                height: double.infinity,
                child: Center(child: Text("Hello world")),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
