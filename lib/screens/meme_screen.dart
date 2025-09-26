import 'package:flutter/material.dart';
import 'package:meme_app/models/meme_model.dart';
import 'package:meme_app/service/meme_service.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meme_app/screens/meme_card.dart';

class MemeHomePage extends StatefulWidget {
  const MemeHomePage({super.key});

  @override
  State<MemeHomePage> createState() => _MemeHomePageState();
}

class _MemeHomePageState extends State<MemeHomePage> {
  List<Meme> memes = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchMemes();
  }

  Future<void> fetchMemes() async {
    final fetchMemes = await MemeService.fetchMemes(context);
    setState(() {
      memes = fetchMemes!;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[400],
        title: Padding(
          padding: EdgeInsetsGeometry.only(top: 10, bottom: 10, left: 5),
          child: Text(
            "Meme App",
            style: GoogleFonts.deliusSwashCaps(
              color: Colors.amber,
              shadows: [
                Shadow(
                  offset: Offset(2, 3),
                  blurRadius: 4.0,
                  color: Colors.red,
                ),
              ],
              fontSize: 35,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.deepPurpleAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: isLoading
            ? Center(child: Text("No Memes Found"))
            : memes.isEmpty
            ? Center(child: Text("No Memes Found"))
            : ListView.builder(
                itemCount: memes.length, // Meme length
                itemBuilder: (context, index) {
                  final meme = memes[index];
                  return MemeCard(
                    title: meme.title,
                    imageUrl: meme.url,
                    ups: meme.ups,
                    postLink: meme.postLink,
                  );
                },
              ),
      ),
    );
  }
}
