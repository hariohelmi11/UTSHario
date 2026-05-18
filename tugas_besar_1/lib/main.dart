import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const TugasBesarApp());
}

class TugasBesarApp extends StatelessWidget {
  const TugasBesarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Besar 1',
      home: const HalamanAcakGambar(),
    );
  }
}

class HalamanAcakGambar extends StatefulWidget {
  const HalamanAcakGambar({super.key});

  @override
  State<HalamanAcakGambar> createState() => _HalamanAcakGambarState();
}

class _HalamanAcakGambarState extends State<HalamanAcakGambar> {
  final List<String> daftarGambar = [
    'assets/images/gambar1.png',
    'assets/images/gambar2.png',
    'assets/images/gambar3.png',
    'assets/images/gambar4.png',
    'assets/images/gambar5.png',
    'assets/images/gambar6.png',
  ];

  final Random random = Random();
  int indexGambar = 0;

  void acakGambar() {
    int indexBaru;

    do {
      indexBaru = random.nextInt(daftarGambar.length);
    } while (indexBaru == indexGambar && daftarGambar.length > 1);

    setState(() {
      indexGambar = indexBaru;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tugas Besar 1',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          const Spacer(),

          Center(
            child: Image.asset(
              daftarGambar[indexGambar],
              width: 220,
              height: 220,
              fit: BoxFit.contain,
            ),
          ),

          const Spacer(),

          Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: ElevatedButton(
              onPressed: acakGambar,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
              ),
              child: const Text('Acak Gambar'),
            ),
          ),
        ],
      ),
    );
  }
}