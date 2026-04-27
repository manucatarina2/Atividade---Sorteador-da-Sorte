import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sorteador da Sorte',
      home: const SorteadorSorte(),
    );
  }
}

class SorteadorSorte extends StatefulWidget {
  const SorteadorSorte({super.key});

  @override
  State<SorteadorSorte> createState() => _SorteadorSorteState();
}

class _SorteadorSorteState extends State<SorteadorSorte> {
  int _numeroSorteado = 0;
  final Random _random = Random();

  void _sortear() {
    setState(() {
      _numeroSorteado = _random.nextInt(100) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sorteador SENAI'),
        backgroundColor: const Color.fromARGB(255, 255, 241, 113),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _numeroSorteado == 0 ? '?' : _numeroSorteado.toString(),
              style: const TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.bold,
                color: Colors.fromARGB(255, 255, 241, 113),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _sortear,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.fromARGB(255, 255, 241, 113),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              child: const Text(
                'Tentar a Sorte',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}