// main.dart
import 'package:flutter/material.dart';
import 'screens/textfields_screen.dart'; // Fragment 1: TextFields
import 'screens/buttons_screen.dart'; // Fragment 2: Botones
import 'screens/selection_screen.dart'; // Fragment 3: Elementos de selección
import 'screens/list_screen.dart'; // Fragment 4: Listas
import 'screens/info_screen.dart'; // Fragment 5: Elementos de información
import 'second_screen.dart'; // Tu nueva pantalla en lib/

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Practica UI',
      theme: ThemeData(primarySwatch: Colors.purple),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Lista de Screens (cada uno corresponde a un Fragment)
  final List<Widget> _screens = [
    const TextFieldsScreen(), // Fragment 1
    const ButtonsScreen(), // Fragment 2
    const SelectionScreen(), // Fragment 3
    ListScreen(), // Fragment 4 -> ListScreen() NO es const
    const InfoScreen(), // Fragment 5
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pantalla Principal")),
      body: Column(
        children: [
          Expanded(child: _screens[_selectedIndex]),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              // Navegar a la segunda pantalla
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SecondScreen()),
              );
            },
            child: const Text("Ir a Segunda Pantalla"),
          ),
          const SizedBox(height: 10),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.text_fields),
            label: "TextFields",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.smart_button),
            label: "Botones",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.check_box),
            label: "Selección",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "Listas"),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: "Info"),
        ],
      ),
    );
  }
}
