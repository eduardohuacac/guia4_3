import 'package:flutter/material.dart';

class ImagePage extends StatelessWidget {
  final String url;
  const ImagePage({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black, // Color de fondo de imagen centrada
        body: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start, // Alinea al inicio horizontalmente
          mainAxisAlignment:
              MainAxisAlignment.spaceBetween, // Espacio entre los elementos
          children: [
            IconButton(
              onPressed: () {
                Navigator.pop(context); // Botón para regresar
              },
              icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
            ),
            Hero(
              tag: url, // Trabaja con el hero de la otra página
              child: Image.network(url),
            ),
            const Divider(),
          ],
        ),
      ),
    );
  }
}
