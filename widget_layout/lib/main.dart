import 'package:flutter/material.dart';

void main() {
  runApp(const HomePage());
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green[800],
          leading: Icon(Icons.home),
          title: const Text('Flutter Layout'),
        ),
        // YANG DIMODIFIKASI
        body: Container(
          margin: const EdgeInsets.all(10.0), // CODE BARU UNTUK MENGATUR MARGIN
          child: Column(
            children: <Widget>[
              const Text(
                'Artikel Terbaru',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Card(
                child: Column(
                  children: <Widget>[
                    Image.network(
                      'https://lonelyplanetimages.imgix.net/a/g/hi/t/f4024c571e5e09ce5e4049bc181500b1-borobudur-temple.jpg?sharp=10&vib=20&w=1200',
                    ),
                    const Text('Candi Borobudur'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}