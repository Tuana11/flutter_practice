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
        appBar: AppBar(title: const Text('Renk Değiştirici')),
        body: const RenkSayfasi(),
      ),
    );
  }
}

class RenkSayfasi extends StatefulWidget {
  const RenkSayfasi({super.key});

  @override
  State<RenkSayfasi> createState() => _RenkSayfasiState();
}

class _RenkSayfasiState extends State<RenkSayfasi> {

  // BURAYA DEVAM ET:
  List <Color> renkler = [Colors.red, Colors.blue, Colors.green, Colors.orange, Colors.purple];
  int _index = 0;
  void _renkDegistir() { 
    setState(() {
      _index = (_index + 1) % renkler.length;
    }); }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 200,
            height: 200,
            color: renkler[_index],
          ),
          const SizedBox(height: 24),
          ElevatedButton(onPressed: _renkDegistir, child: const Text('Renk Değiştir'),),
        ],
      ),
    );
  }
}