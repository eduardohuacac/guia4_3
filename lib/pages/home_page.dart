import 'package:flutter/material.dart';
import 'package:guia4_3/data/images_data.dart';
import 'package:guia4_3/pages/images_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Nuestra Galería',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.black,
      ),
      body: GridView.extent(
        maxCrossAxisExtent: 150.0,
        padding: const EdgeInsets.all(5.0),
        mainAxisSpacing: 5.0,
        crossAxisSpacing: 5.0,

        children: _imagesList,
      ),
    );
  }

  List<Widget> get _imagesList {
    List<Widget> _listImages = [];

    for (var image in images) {
      _listImages.add(
        ClipRRect(
          // ClipRRect para bordes redondeados
          borderRadius: BorderRadius.circular(7), //Bordes redondeados
          child: GestureDetector(
            // Detecta taps
            onTap: () {
              Navigator.push(
                // Navega a la página de la imagen
                context,
                MaterialPageRoute(builder: (context) => ImagePage(url: image)),
              );
            },
            child: Hero(
              // Widget para animación entre pantallas
              tag: image,
              child: Image.network(image, fit: BoxFit.cover),
            ),
          ),
        ),
      );
    }
    ;
    return _listImages;
  }
}
