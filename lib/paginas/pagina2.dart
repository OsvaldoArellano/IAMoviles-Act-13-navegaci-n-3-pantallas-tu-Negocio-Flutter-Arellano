import 'package:flutter/material.dart';

// --- PANTALLA 2: CATEGORÍAS (Basada en tu Código 2) ---
class CategoriasScreen extends StatelessWidget {
  const CategoriasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("La Casita de Papel", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
        centerTitle: true,
                actions: [
          IconButton(
            icon: const Icon(Icons.person, color: Colors.white),
            onPressed: () {
              // TODO: Handle person icon tap
            },
          ),
          IconButton(
            icon: const Icon(Icons.list_sharp, color: Colors.white),
            onPressed: () {
              // TODO: Handle list icon tap
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            const Text('Categorias', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: [
                  _buildCatItem(Icons.menu_book, "Cuadernos"),
                  _buildCatItem(Icons.edit, "Lápices"),
                  _buildCatItem(Icons.brush, "Didáctico"),
                  _buildCatItem(Icons.folder, "Carpetas"),
                  _buildCatItem(Icons.color_lens, "Colores"),
                  _buildCatItem(Icons.straighten, "Reglas"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCatItem(IconData icon, String text) {
    return Container(
      decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(15)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 40),
          const SizedBox(height: 10),
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// Componente reutilizado del código 1
class ProductoCardHorizontal extends StatelessWidget {
  final String subtitulo, titulo, imageUrl;
  const ProductoCardHorizontal({super.key, required this.subtitulo, required this.titulo, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(subtitulo, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Container(
          height: 120,
          decoration: BoxDecoration(color: Colors.red.shade400, borderRadius: BorderRadius.circular(20)),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(20)),
                child: Image.network(imageUrl, width: 120, height: 120, fit: BoxFit.cover),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(titulo, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}