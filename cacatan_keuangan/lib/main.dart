import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "92202075 - Catatan Keuangan Pribadi",
      home: Scaffold(
        // Menggunakan Column karena ada dua objek yang ingin dipisahkan
        body: 
          Column(
            children: <Widget>[
              // Menggunakan Stack untuk mengatur posisi header dan ringkasan
              Stack(
                children: <Widget>[
                  backgroundHeader(),
                  summaryCash(),
                ],
              ),
              // Bagian ini menampilkan riwayat pengeluaran dan pemasukan
              cardDetail("Makan Siang", "Beli Makan Di Warung Padang", "15.000", "out"),
              cardDetail("Bonus", "Dapat Hibah Penelitian", "30.000.000", "in"),
              cardDetail("Beli Baju", "Baju Kerja Kantor", "250.000", "out"),
            ],
          ),
        ),
      );
  }
}

Widget cardDetail(String title, String description, String price, String type) {
  // Membuat kartu riwayat transaksi
  return Card(
    // Mengatur jarak luar kartu
    margin: const EdgeInsets.only(top: 15, left: 15, right: 15),
    // Memberikan bayangan pada kartu
    elevation: 8,
    // Isi kartu menggunakan ListTile agar mudah diatur posisinya
    child: ListTile(
      // Bagian kiri kartu: ikon
      leading: Icon(
        type == "out" ? Icons.subdirectory_arrow_left : Icons.subdirectory_arrow_right,
        color: type == "out" ? Colors.redAccent : Colors.lightGreen,
      ),
      // Bagian tengah atas: judul transaksi
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      // Bagian tengah bawah: keterangan transaksi
      subtitle: Text(description),
      // Bagian kanan kartu: jumlah uang
      trailing: Text(
        "Rp $price",
        style: TextStyle(
          color: type == "out" ? Colors.redAccent : Colors.lightGreen,
        ),
      ),
    ),
  );
}

Widget summaryCash() {
  // Kontainer berwarna putih untuk ringkasan keuangan
  return Positioned(
    top: 180,
    left: 20,
    child: Container(
      width: 370,
      height: 140,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 30.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Column(
              children: const <Widget>[
                Text("Penghasilan"),
                Divider(),
                Text(
                  "Rp 30.000.000",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Column(
              children: const <Widget>[
                Text("Pengeluaran"),
                Divider(),
                Text(
                  "Rp 265.000",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

Widget backgroundHeader() {
  // Kontainer berwarna merah muda sebagai latar belakang bagian atas
  return Container(
    height: 300,
    width: double.infinity,
    decoration: const BoxDecoration(
      color: Colors.pinkAccent,
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(30),
        bottomRight: Radius.circular(30),
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.only(top: 60, left: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const <Widget>[
          Text(
            "Arie Gunawan",
            style: TextStyle(
              fontSize: 25,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "0817708510",
            style: TextStyle(
              fontSize: 15,
              color: Colors.white,
            ),
          ),
        ],
      ),
    ),
  );
}