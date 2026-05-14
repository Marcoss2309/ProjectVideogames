import 'package:flutter/material.dart';
import 'contenido_screen.dart';

class CategoriasScreen extends StatelessWidget {
  const CategoriasScreen({super.key});

  final List<Map<String, dynamic>> categorias = const [
    {'nombre': 'Sandbox (mundo abierto)', 'icono': Icons.apps},
    {'nombre': 'Shooters (FPS y TPS)', 'icono': Icons.gps_fixed},
    {
      'nombre': 'Arena de batalla multijugador en línea (MOBA)',
      'icono': Icons.sports_esports,
    },
    {'nombre': 'Juegos de rol (RPG, ARPG y más)', 'icono': Icons.shield},
    {'nombre': 'Simulación y deportes', 'icono': Icons.sports_soccer},
    {'nombre': 'Acción-aventura', 'icono': Icons.explore},
    {'nombre': 'Plataformas', 'icono': Icons.layers},
    {'nombre': 'Supervivencia y terror', 'icono': Icons.dangerous},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CATEGORÍAS'), centerTitle: true),
      body: ListView.builder(
        itemCount: categorias.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(categorias[index]['icono'], color: Colors.orange),
            title: Text(
              categorias[index]['nombre'],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ContenidoScreen(categoria: categorias[index]['nombre']),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
