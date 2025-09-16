import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Contoh ListView & GridView')),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ListTile(
              leading: Icon(Icons.map),
              title: Text('Map'),
            ),
            const ListTile(
              leading: Icon(Icons.photo_album),
              title: Text('Album'),
            ),
            const ListTile(
              leading: Icon(Icons.phone),
              title: Text('Phone'),
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "Warna Horizontal:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  Container(width: 140, color: Colors.red),
                  Container(width: 140, color: Colors.blue),
                  Container(width: 140, color: Colors.green),
                  Container(width: 140, color: Colors.yellow),
                  Container(width: 140, color: Colors.orange),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "Grid Item:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            // GridView dengan 2 kolom
            Expanded(
              child: GridView.count(
                crossAxisCount: 2, // 2 item per baris
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                padding: const EdgeInsets.all(16),
                children: List.generate(12, (index) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[200], // abu-abu tipis
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        'Item $index',
                        style: const TextStyle(fontSize: 22),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}