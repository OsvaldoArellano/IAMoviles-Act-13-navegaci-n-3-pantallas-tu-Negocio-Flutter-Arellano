import 'package:flutter/material.dart';

// --- PANTALLA 1: NOVEDADES (Basada en tu Código 1) ---
class NovedadesScreen extends StatelessWidget {
  const NovedadesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3EAEA),
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text("La Casita de Papel", style: TextStyle(color: Colors.white)),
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
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Text('Novedades', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 20),
          ProductoCardHorizontal(
            subtitulo: "Destacado",
            titulo: "Juego Geometrico amarillo",
            imageUrl: "https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/d.png",
          ),
          SizedBox(height: 20),
          ProductoCardHorizontal(
            subtitulo: "Llega Pronto",
            titulo: "Set de acuarelas",
            imageUrl: "https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/e.png",
          ),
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