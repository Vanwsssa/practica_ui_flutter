import 'package:flutter/material.dart';

class ListScreen extends StatelessWidget {
  ListScreen({super.key});

  // Lista de ejemplo
  final List<String> items = [
    "Aprender Flutter 💻",
    "Estudiar Kotlin 📚",
    "Hacer práctica de UI 🎨",
    "Crear aplicación divertida 🐧",
    "Agregar más elementos 🌸",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Fragment 4: Listas"),
        backgroundColor: Colors.pinkAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              "Contenido de la aplicación",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            // ListView
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    color: Colors.pink[50],
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: const Icon(
                        Icons.check_circle,
                        color: Colors.pinkAccent,
                      ),
                      title: Text(
                        items[index],
                        style: const TextStyle(fontSize: 18),
                      ),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Seleccionaste: ${items[index]} 💖"),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            // Imagen al final
            Image.network(
              "https://upload.wikimedia.org/wikipedia/commons/8/83/Penguin_icon.png",
              height: 120,
            ),
          ],
        ),
      ),
    );
  }
}
