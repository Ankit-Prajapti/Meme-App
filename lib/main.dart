import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Meme App",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primaryColor: Colors.indigo[400]),
      home: MyWidget(),
    );
  }
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[200],
        title: Text(
          "Meme App",
          style: TextStyle(
            color: Colors.amber,
            shadows: [
              Shadow(
                offset: Offset(2, 3),
                blurRadius: 4.0,
                color: Colors.red,
              )
            ],
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
