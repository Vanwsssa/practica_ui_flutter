import 'package:flutter/material.dart';

class SelectionScreen extends StatefulWidget {
  const SelectionScreen({super.key});

  @override
  State<SelectionScreen> createState() => _SelectionScreenState();
}

class _SelectionScreenState extends State<SelectionScreen> {
  bool _estudioChecked = false;
  String _heladoSeleccionado = "";
  bool _modoOscuro = false;

  String get mensajeHelado {
    if (_heladoSeleccionado.isEmpty)
      return "No seleccionaste tu helado favorito 🍦";
    return "Te gusta más el helado de $_heladoSeleccionado 🍨";
  }

  String get mensajeEstudio {
    return _estudioChecked
        ? "¡Genial que te guste estudiar Sistemas! 💻"
        : "¡Ánimo! Seguro le tomarás gusto pronto 😉";
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: _modoOscuro ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Fragment 3: Elementos de selección"),
          backgroundColor: Colors.pinkAccent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Selecciona tus preferencias",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              // CheckBox
              CheckboxListTile(
                title: const Text(
                  "Te gusta estudiar Ing en Sistemas Computacionales",
                ),
                value: _estudioChecked,
                onChanged: (bool? value) {
                  setState(() {
                    _estudioChecked = value ?? false;
                  });
                },
              ),
              const SizedBox(height: 20),
              // RadioButton
              const Text("¿Cuál helado te gusta más?"),
              ListTile(
                title: const Text("Chocolate 🍫"),
                leading: Radio<String>(
                  value: "Chocolate",
                  groupValue: _heladoSeleccionado,
                  onChanged: (value) {
                    setState(() {
                      _heladoSeleccionado = value!;
                    });
                  },
                ),
              ),
              ListTile(
                title: const Text("Vanilla 🍦"),
                leading: Radio<String>(
                  value: "Vanilla",
                  groupValue: _heladoSeleccionado,
                  onChanged: (value) {
                    setState(() {
                      _heladoSeleccionado = value!;
                    });
                  },
                ),
              ),
              const SizedBox(height: 20),
              // Switch
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Modo Oscuro 🌙"),
                  Switch(
                    value: _modoOscuro,
                    onChanged: (value) {
                      setState(() {
                        _modoOscuro = value;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 30),
              // Mensajes
              Text(
                mensajeEstudio,
                style: const TextStyle(fontSize: 16, color: Colors.deepPurple),
              ),
              const SizedBox(height: 10),
              Text(
                mensajeHelado,
                style: const TextStyle(fontSize: 16, color: Colors.deepPurple),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
