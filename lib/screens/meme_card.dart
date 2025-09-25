import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class MemeCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final int ups;
  final String postLink;
  const MemeCard({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.ups,
    required this.postLink,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Colors.white],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CachedNetworkImage(
                
                imageUrl: imageUrl,
                placeholder: (context, url) =>
                    Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) => Icon(Icons.error),
                width: double.infinity,
                height: 300,
                fit: BoxFit.cover,
              ),

              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 4,),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Ups: $ups',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.red

                ),),
                TextButton(onPressed: 
                () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Link : $postLink')));
                }, child: Text("View Post", style: TextStyle(
                  color: Colors.deepPurple
                ),))
              ], )
            ],
          ),
        ),
      ),
    );
  }
}
