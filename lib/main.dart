import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Hesap Makinesi')),
        body: const HesapSayfasi(),
      ),
    );
  }
}

class HesapSayfasi extends StatefulWidget {
  const HesapSayfasi({super.key});

  @override
  State<HesapSayfasi> createState() => _HesapSayfasiState();
}

class _HesapSayfasiState extends State<HesapSayfasi> {
  int _sayi = 0;

  void _artir(){
    setState(() {
      _sayi++;
    });
  }
  void _azalt(){
    setState(() {
      _sayi--;
    });
  }
  void _sifirla(){
    setState(() {
      _sayi = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$_sayi',
            style: const TextStyle(fontSize: 48, fontWeight:FontWeight.bold),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(onPressed: _artir, child: const Text('+1'),
              ),
              const SizedBox(width: 16),
              ElevatedButton(onPressed: _azalt, child: const Text('-1'),
              ),
            ],
          ),
          TextButton(onPressed: _sifirla, child: const Text('Sıfırla'),
          ),
        ],
      )
    );
  }
}