import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '92202075 - Dashboard',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Arie Gunawan - Dashboard'),
        ),
        body: GridView.count(
          crossAxisCount: 2,
          children: <Widget>[
            Card(
              color: Colors.blue,
              child: InkWell(
                onTap: () {},
                splashColor: Colors.blue.withAlpha(30),
                child: const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.shopping_cart,
                        size: 70,
                        color: Colors.white,
                      ),
                      Text(
                        'Belanja',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Card(
              color: Colors.green,
              child: InkWell(
                onTap: () {},
                splashColor: Colors.green.withAlpha(30),
                child: const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.payment,
                        size: 70,
                        color: Colors.white,
                      ),
                      Text(
                        'Pembayaran',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Card(
              color: Colors.yellow,
              child: InkWell(
                onTap: () {},
                splashColor: Colors.yellow.withAlpha(30),
                child: const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.dashboard,
                        size: 70,
                        color: Colors.white,
                      ),
                      Text(
                        'Dashboard',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Card(
              color: Colors.red,
              child: InkWell(
                onTap: () {},
                splashColor: Colors.red.withAlpha(30),
                child: const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.settings,
                        size: 70,
                        color: Colors.white,
                      ),
                      Text(
                        'Pengaturan',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}