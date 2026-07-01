import 'package:flutter/material.dart';

Widget bottomNavBar(BuildContext context, int currentIndex) {
  return BottomNavigationBar(
    currentIndex: currentIndex,
    onTap: (index) {
      if (index == currentIndex) return;
      if (index == 0) {
        Navigator.pushReplacementNamed(context, '/recomendaciones');
      } else if (index == 1) {
        Navigator.pushReplacementNamed(context, '/lista');
      } else {
        Navigator.pushReplacementNamed(context, '/recomendaciones-guardadas');
      }
    },
    items: const [
      BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Recomendaciones'),
      BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Lista de libros'),
      BottomNavigationBarItem(icon: Icon(Icons.visibility), label: 'Guardadas'),
    ],
  );
}
