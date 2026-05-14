import 'package:flutter/material.dart';
import 'videojuego.dart';

class ContenidoScreen extends StatelessWidget {
  final String categoria;
  const ContenidoScreen({super.key, required this.categoria});

  @override
  Widget build(BuildContext context) {
    final juegos = bibliotecaGlobal
        .where((j) => j.categoria == categoria)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(categoria)),
      body: juegos.isEmpty
          ? const Center(child: Text('No hay juegos en esta categoría.'))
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
                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Expanded(
                        child: Center(
                          child: Icon(
                            Icons.image,
                            size: 50,
                            color: Colors.white10,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              juegos[index].nombre,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              juegos[index].descripcion,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
