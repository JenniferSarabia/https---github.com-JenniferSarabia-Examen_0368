import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/widgets/barra_navegacion_inferior.dart';

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF004691),
        foregroundColor: Colors.white,
        title: const Text("URBA Y FLOW", style: TextStyle(fontWeight: FontWeight.w900)),
        centerTitle: true,
        actions: const [Icon(Icons.search), SizedBox(width: 15)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Women   Men   Kids", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF004691))),
            const SizedBox(height: 20),
            const Text("Must Haves, Best Sellers", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFF002D5E))),
            const SizedBox(height: 15),
            Row(
              children: [
                _box("New for\nSummer", const [Color(0xFF005BC4), Color(0xFF67A1FF)]),
                const SizedBox(width: 15),
                _box("Really Hot\nSales", const [Color(0xFF003B7A), Color(0xFF005BC4)]),
              ],
            ),
            const SizedBox(height: 25),
            _listAction(
              "Women Bags", 
              () => context.goNamed('coleccion'), 
              "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/main/kk.jpg"
            ),
            _listAction(
              "Shoes", 
              () => context.goNamed('detalle'), 
              "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/main/kkk.jfif"
            ),
            const SizedBox(height: 30),
            const Center(child: Text("Jennifer Sarabia 6J", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF004691)))),
          ],
        ),
      ),
      bottomNavigationBar: barraNavegacionInferior(),
    );
  }

  Widget _box(String txt, List<Color> colors) => Expanded(
    child: Column(
      children: [
        Container(
          height: 150,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: colors),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: const Center(child: Icon(Icons.star, color: Colors.white, size: 50)),
        ),
        Text(txt, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    ),
  );

  Widget _listAction(String t, Function onTap, String imageUrl) => GestureDetector(
    onTap: () => onTap(),
    child: Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(color: Colors.white, border: Border.all(color: const Color(0xFF004691)), borderRadius: BorderRadius.circular(10)),
      child: Row(
        children: [
          Expanded(child: Text(t, style: const TextStyle(fontWeight: FontWeight.bold))),
          const SizedBox(width: 15),
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.network(imageUrl, width: 60, height: 60, fit: BoxFit.cover),
          ),
          const SizedBox(width: 10),
          const Icon(Icons.chevron_right),
        ],
      ),
    ),
  );
}
