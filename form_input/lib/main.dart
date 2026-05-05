import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    title: '92202075 - Form Input Lanjutan',
    home: BelajarForm(),
  ));
}

class BelajarForm extends StatefulWidget {
  const BelajarForm({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _BelajarFormState createState() => _BelajarFormState();
}

class _BelajarFormState extends State<BelajarForm> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Arie Gunawan - Form Input"),
      ),
      body: Form(
        key: _formKey,
        child: Container(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukan NIM Anda",
                  labelText: "NIM",
                  icon: Icon(Icons.key),
                ),
              ),
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukan Nama Lengkap Anda",
                  labelText: "Nama Lengkap",
                  icon: Icon(Icons.people),
                ),
              ),
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukan Tempat Lahir Anda",
                  labelText: "Tempat Lahir",
                  icon: Icon(Icons.home),
                ),
              ),
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukan Tanggal Lahir Anda",
                  labelText: "Tanggal Lahir",
                  icon: Icon(Icons.calendar_month),
                ),
              ),
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukan Alamat Anda",
                  labelText: "Alamat",
                  icon: Icon(Icons.room),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: ElevatedButton(
                  onPressed: () {
                    // Validasi akan mengembalikan true jika formulir benar, atau false jika salah
                    if (_formKey.currentState!.validate()) {
                      // Proses data yang dimasukkan di sini
                    }
                  },
                  child: const Text('Submit'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}