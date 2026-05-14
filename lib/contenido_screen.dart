import 'package:flutter/material.dart';
import 'videojuego.dart';

class ContenidoScreen extends StatelessWidget {
  final String categoria;
  const ContenidoScreen({super.key, required this.categoria});

  
  void _mostrarDetalles(BuildContext context, Videojuego juego) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          juego.nombre,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  juego.imagenUrl,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 15),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _infoBadge(Icons.star, '${juego.puntuacion}', Colors.amber),
                  _infoBadge(Icons.calendar_today, juego.lanzamiento, Colors.blueGrey),
                ],
              ),
              const Divider(height: 30),
              
              Text(
                juego.descripcionLarga,
                textAlign: TextAlign.justify,
                style: const TextStyle(fontSize: 14, height: 1.4),
              ),
              const SizedBox(height: 20),
              
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Desarrollado por: ${juego.desarrollador}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'CERRAR',
              style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  
  Widget _infoBadge(IconData icono, String texto, Color color) {
    return Row(
      children: [
        Icon(icono, color: color, size: 20),
        const SizedBox(width: 5),
        Text(texto, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    
    final juegos = bibliotecaGlobal
        .where((j) => j.categoria == categoria)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(categoria),
        backgroundColor: Colors.orange,
      ),
      body: juegos.isEmpty
          ? const Center(child: Text('No hay juegos disponibles.'))
          : GridView.builder(
              padding: const EdgeInsets.all(15),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.7,
              ),
              itemCount: juegos.length,
              itemBuilder: (context, index) {
                final juego = juegos[index];
                return Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => _mostrarDetalles(context, juego),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Image.asset(
                            juego.imagenUrl,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            // Si olvidas una imagen, esto evita que la app truene
                            errorBuilder: (context, error, stackTrace) => 
                                const Center(child: Icon(Icons.broken_image, color: Colors.red)),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                juego.nombre,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                juego.descripcionCorta,
                                style: const TextStyle(fontSize: 11, color: Colors.black54),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}