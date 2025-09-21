import 'package:flutter/material.dart';
import 'dart:async';

class InfoScreen extends StatefulWidget {
  const InfoScreen({super.key});

  @override
  State<InfoScreen> createState() => _InfoScreenState();
}

class _InfoScreenState extends State<InfoScreen> {
  double _progress = 0;
  bool _showSecondImage = false;

  @override
  void initState() {
    super.initState();
    _startProgress();
  }

  void _startProgress() {
    Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        _progress += 0.02;
        if (_progress >= 1.0) {
          _progress = 1.0;
          _showSecondImage = true;
          timer.cancel();
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Fragment 5: Elementos de información"),
        backgroundColor: Colors.pinkAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            const Text(
              "Información importante de la aplicación",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            const Text(
              "Esta pantalla muestra cómo se pueden combinar TextView, ImageView y ProgressBar para crear elementos visuales interactivos y llamativos.",
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            // Imagen inicial
            Image.network(
              "https://upload.wikimedia.org/wikipedia/commons/8/83/Penguin_icon.png",
              height: 120,
            ),
            const SizedBox(height: 30),
            // ProgressBar
            LinearProgressIndicator(
              value: _progress,
              backgroundColor: Colors.pink[100],
              color: Colors.pinkAccent,
              minHeight: 12,
            ),
            const SizedBox(height: 20),
            // Mensaje al completar
            if (_showSecondImage)
              Column(
                children: [
                  const Text(
                    "¡Carga completada! 🌟",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Image.network(
                    "https://upload.wikimedia.org/wikipedia/commons/4/45/Snoopy_dancing.png",
                    height: 120,
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
