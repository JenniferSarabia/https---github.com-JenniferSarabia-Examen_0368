import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Pantalla2 extends StatelessWidget {
  const Pantalla2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => context.goNamed('inicio'),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: const Color(0xFF004691),
        title: const Text("Mini Leather...", style: TextStyle(fontSize: 18)),
        actions: [const Icon(Icons.search), const SizedBox(width: 15)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Contenedor de Imagen Principal
            Container(
              height: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: Colors.black, width: 1.5),
                image: const DecorationImage(
                  image: NetworkImage("https://images.unsplash.com/photo-1542291026-7eec264c27ff?q=80&w=600"), // Imagen de Tenis
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Título y Precio
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Expanded(
                  child: Text(
                    "Mini Leather\nOlimpia Bag",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, height: 1.1),
                  ),
                ),
                Text("\$80", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 15),
            // Descripción
            const Text(
              "Crafted in grainy leather, this bag features foldover flap with magnetic closure, polished chain strap, the interior has a zip compartment and wall slip pocket.",
              style: TextStyle(color: Colors.black87, fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 20),
            // Selector de Color
            const Text("Color:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            Row(
              children: [
                _colorDot(Colors.white, isSelected: true),
                _colorDot(Colors.grey),
                _colorDot(Colors.brown),
                _colorDot(Colors.black),
              ],
            ),
            const SizedBox(height: 30),
            // Botones Finales
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      side: const BorderSide(color: Colors.black, width: 1.5),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
                    ),
                    child: const Text("Add to Cart", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 1.5)),
                  padding: const EdgeInsets.all(10),
                  child: const Icon(Icons.favorite_border),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _colorDot(Color color, {bool isSelected = false}) => Container(
    margin: const EdgeInsets.only(right: 12),
    height: 30,
    width: 30,
    decoration: BoxDecoration(
      color: color,
      shape: BoxShape.circle,
      border: Border.all(color: isSelected ? const Color(0xFF004691) : Colors.black45, width: isSelected ? 2 : 1),
    ),
  );
}