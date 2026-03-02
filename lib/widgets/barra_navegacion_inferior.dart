
import 'package:flutter/material.dart';

Widget barraNavegacionInferior() {
  return BottomNavigationBar(
    type: BottomNavigationBarType.fixed,
    selectedItemColor: const Color(0xFF004691), // Azul Urba y Flow
    unselectedItemColor: Colors.black54,
    showUnselectedLabels: true,
    selectedFontSize: 12,
    unselectedFontSize: 12,
    items: const [
      BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
      BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
      BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Favorites'),
      BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: 'Bag'),
      BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Account'),
    ],
  );
}
