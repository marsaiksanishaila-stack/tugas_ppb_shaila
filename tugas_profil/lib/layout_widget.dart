import 'package:flutter/material.dart';

class LayoutWidget extends StatelessWidget {
  const LayoutWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil Saya"),
      ),
      body: Column(
        children: [
          Image.asset('image/profil.jpg'),
          SizedBox(height: 10),
          Text(
            'SHAILA MARSA IKSANI',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold
            ),
            ),
            SizedBox(height: 10),
            Text(
              'Siswa SMK YPC',
              style: TextStyle(
                color: Colors.pinkAccent
              ) ,
              ),
              SizedBox(height: 10),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [Icon(Icons.call),Text('call'),],
                  ),
                  Column(
                    children: [Icon(Icons.map),Text('Route'),],
                  ),
                  Column(
                    children: [Icon(Icons.share),Text('Share'),],
                  )
                ],
              )
        ],
      ),
    );
  }
}