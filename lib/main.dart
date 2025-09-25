import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meme_app/screens/meme_screen.dart';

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
      theme: ThemeData(primaryColor: Colors.indigo[400],
      visualDensity: VisualDensity.adaptivePlatformDensity),
      home: MemeHomePage(),
    );
  }
}

