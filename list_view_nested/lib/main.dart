import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    // Menghilangkan label debug di pojok kanan atas
    debugShowCheckedModeBanner: false,
    title: '92202075 - List View Nested',
    home: MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Menempatkan judul di tengah atas
        title: const Center(child: Text("Arie Gunawan - List View Nested")),
      ),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 20, left: 15),
            child: Text("Headline News"),
          ),
          SingleChildScrollView(
            // Mengubah arah gulir menjadi mendatar/ke samping
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 15, left: 15),
                  child: Container(
                    width: 200,
                    height: 150,
                    decoration: const BoxDecoration(
                      color: Colors.grey,
                      image: DecorationImage(
                        image: NetworkImage(
                          "https://upload.wikimedia.org/wikipedia/commons/thumb/e/e1/Pemandangan_Gunung_Bromo.jpg/960px-Pemandangan_Gunung_Bromo.jpg",
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 15, left: 15),
                  child: Container(
                    width: 200,
                    height: 150,
                    decoration: const BoxDecoration(
                      color: Colors.grey,
                      image: DecorationImage(
                        image: NetworkImage(
                          "https://www.gardaoto.com/wp-content/uploads/2022/09/10-Pemandangan-Alam-Paling-Indah-yang-Wajib-Kalian-Datangi.jpg",
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 15, left: 15),
            child: Text("List All News"),
          ),
          ListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              ListTile(
                leading: Container(
                  height: 50,
                  width: 50,
                  decoration: const BoxDecoration(
                    color: Colors.grey,
                    image: DecorationImage(
                      image: NetworkImage(
                        "https://images.pexels.com/photos/533931/pexels-photo-533931.jpeg",
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                title: const Text("Judul Pertama"),
                subtitle: const Text("Deskripsi pertama"),
                trailing: const Icon(Icons.bookmark),
              ),
              ListTile(
                leading: Container(
                  height: 50,
                  width: 50,
                  decoration: const BoxDecoration(
                    color: Colors.grey,
                    image: DecorationImage(
                      image: NetworkImage(
                        "https://images.pexels.com/photos/533931/pexels-photo-533931.jpeg",
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                title: const Text("Judul Kedua"),
                subtitle: const Text("Deskripsi kedua"),
                trailing: const Icon(Icons.bookmark),
              ),
            ],
          ),
        ],
      ),
    );
  }
}