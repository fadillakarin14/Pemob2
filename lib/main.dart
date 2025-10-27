import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// ## Fitur 3: Tema Sistem (ThemeMode.system) ##
// Widget utama aplikasi (MyApp)
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Proyek Flutter',
      
      // Tentukan tema terang
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      
      // Tentukan tema gelap
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      
      // Ini adalah kunci untuk tema otomatis berdasarkan pengaturan OS
      themeMode: ThemeMode.system, 
      
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ## Fitur 1: Form dengan setState ##
// Halaman utama (HomePage) yang berisi form
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Variabel state untuk menyimpan nilai dari form
  String _nama = '';
  String _email = '';
  String _telepon = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Form Sederhana'),
        actions: [
          // ## Fitur 2: Tombol Navigasi ke Halaman "Tentang" ##
          IconButton(
            icon: Icon(Icons.info_outline),
            onPressed: () {
              // Menggunakan Navigator.push untuk pindah ke AboutPage
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AboutPage()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Field untuk Nama
            TextField(
              decoration: InputDecoration(
                labelText: 'Nama',
                border: OutlineInputBorder(),
              ),
              // Panggil setState() setiap kali teks berubah
              onChanged: (nilai) {
                setState(() {
                  _nama = nilai;
                });
              },
            ),
            SizedBox(height: 16),

            // Field untuk Email
            TextField(
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
              onChanged: (nilai) {
                setState(() {
                  _email = nilai;
                });
              },
            ),
            SizedBox(height: 16),

            // Field untuk Telepon
            TextField(
              decoration: InputDecoration(
                labelText: 'Telepon',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
              onChanged: (nilai) {
                setState(() {
                  _telepon = nilai;
                });
              },
            ),

            // Bagian untuk menampilkan data state secara real-time
            SizedBox(height: 32),
            Text(
              'Data yang Tersimpan di State:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text('Nama: $_nama'),
            Text('Email: $_email'),
            Text('Telepon: $_telepon'),
          ],
        ),
      ),
    );
  }
}

// ## Fitur 2: Halaman "Tentang" ##
// Halaman "Tentang" (AboutPage)
class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tentang Aplikasi'),
        // Tombol kembali akan muncul otomatis
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Text(
            'Ini adalah aplikasi demo sederhana untuk menunjukkan penggunaan form dengan setState, navigasi antar halaman, dan tema sistem (light/dark mode) otomatis.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ),
    );
  }
}