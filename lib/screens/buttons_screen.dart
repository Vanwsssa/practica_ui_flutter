import 'package:flutter/material.dart';

class ButtonsScreen extends StatefulWidget {
  const ButtonsScreen({super.key});

  @override
  State<ButtonsScreen> createState() => _ButtonsScreenState();
}

class _ButtonsScreenState extends State<ButtonsScreen> {
  String _mensaje = "¡Presiona un botón para interactuar!";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Fragment 2: Botones"),
        backgroundColor: Colors.pinkAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            const Text(
              "Ejemplo de Buttons e ImageButtons",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
              ),
              onPressed: () {
                setState(() {
                  _mensaje = "¡Botón normal presionado! 💖";
                });
              },
              child: const Text("Botón normal", style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  _mensaje = "¡Botón con ícono presionado! 🐧";
                });
              },
              icon: const Icon(Icons.pets, color: Colors.pinkAccent),
              label: const Text(
                "Botón con ícono",
                style: TextStyle(fontSize: 18, color: Colors.pinkAccent),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.pinkAccent, width: 2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
              ),
            ),
            const SizedBox(height: 40),
            Text(
              _mensaje,
              style: const TextStyle(fontSize: 18, color: Colors.deepPurple),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            IconButton(
              onPressed: () {
                setState(() {
                  _mensaje = "¡ImageButton presionado! 🐧✨";
                });
              },
              icon: Image.network(
                "https://upload.wikimedia.org/wikipedia/commons/8/83/Penguin_icon.png",
              ),
              iconSize: 80,
            ),
          ],
        ),
      ),
    );
  }
}
