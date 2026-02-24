import 'package:flutter/material.dart';

// --- PANTALLA 3: DETALLE (Basada en tu Código 3) ---
class DetalleProductoScreen extends StatelessWidget {
  const DetalleProductoScreen({super.key});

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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Container(
          decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(30)),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                child: Image.network(
                  'https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/de.png',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 20),
              const Text('Juego de Fichas', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              const Text('\$250.00', style: TextStyle(color: Colors.white, fontSize: 20)),
              const SizedBox(height: 15),
              const Text(
                'Material didáctico de madera diseñado para desarrollar habilidades matemáticas y motrices...',
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
              const Align(
                alignment: Alignment.bottomRight,
                child: Icon(Icons.bookmark, color: Colors.white, size: 40),
              ),
            ],
          ),
        ),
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