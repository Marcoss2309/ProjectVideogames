import 'package:flutter/material.dart';
import 'categorias_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.videogame_asset, size: 100, color: Colors.orange),
            const SizedBox(height: 20),
            const Text(
              'GAME STORE',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 50),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.black,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CategoriasScreen(),
                  ),
                );
              },
              child: const Text('INGRESAR AL CATÁLOGO'),
            ),
          ],
        ),
      ),
    );
  }
}
