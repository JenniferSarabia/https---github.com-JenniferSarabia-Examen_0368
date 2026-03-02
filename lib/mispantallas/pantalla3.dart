import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/widgets/barra_navegacion_inferior.dart';

class Pantalla3 extends StatelessWidget {
  const Pantalla3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => context.goNamed('inicio'),
        ),
        title: const Text("Ofertas Disponibles", 
          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF004691))),
        actions: const [Icon(Icons.search), SizedBox(width: 15)],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Filtros y Orden (como en el wireframe)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Filters", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("Sorting", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(15),
              crossAxisSpacing: 15,
              mainAxisSpacing: 20,
              childAspectRatio: 0.7,
              children: [
                _itemProducto("AIR JORDAN 1 MID", "\$1799.00", "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/main/1.jfif"),
                _itemProducto("ADIDAS ESSENTIALS", "\$899.00", "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/main/2.jfif"),
                _itemProducto("VANS OLD SKOOL", "\$1099.00", "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/main/3.jfif"),
                _itemProducto("NIKE JOGGERS", "\$849.00", "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/main/3.jfif"),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: barraNavegacionInferior(),
    );
  }

  Widget _itemProducto(String nombre, String precio, String url) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade300),
              image: DecorationImage(image: NetworkImage(url), fit: BoxFit.cover),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(nombre, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        Text(precio, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
