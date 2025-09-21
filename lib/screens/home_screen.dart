import 'package:flutter/material.dart';
import 'textfields_screen.dart';
import 'buttons_screen.dart';
import 'selection_screen.dart';
import 'list_screen.dart';
import 'info_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // Lista de screens (fragments)
  final List<Widget> _screens = [
    const TextFieldsScreen(),
    const ButtonsScreen(),
    const SelectionScreen(),
    ListScreen(),
    const InfoScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.pinkAccent,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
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
