import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    // return const Placeholder();
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Center(
            child: Text('Tugas Besar 1', style: TextStyle(color: Colors.white)),
          ),
          backgroundColor: Colors.blue,
        ),
        body: AcakGambar(),
      ),
    );
  }
}

class AcakGambar extends StatefulWidget {
  const AcakGambar({Key? key}) : super(key: key);

  @override
  _AcakGambarState createState() => _AcakGambarState();
}

class _AcakGambarState extends State<AcakGambar> {
  int gambar = 1;

  void _acakAngkaGambar() {
    setState(() {
      gambar = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                child: Image.asset('images/pic$gambar.png'),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: _acakAngkaGambar,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            child: Text('Acak Gambar', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
