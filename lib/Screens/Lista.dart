import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:prueba_02/Screens/BottomNav.dart';

class Listascreen extends StatelessWidget {
  const Listascreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: bottomNavBar(context, 1),
      body: FutureBuilder(
        future: cargarLibros(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          List libros = snapshot.data as List;

          return ListView.builder(
            itemCount: libros.length,
            itemBuilder: (context, index) {
              var libro = libros[index];
              return ListTile(
                leading: Image.network(
                  libro['detalles']['imagen_portada'],
                  width: 50,
                ),
                title: Text(libro['titulo']),
                subtitle: Text(libro['género']),
                onTap: () => mostrarDetalles(context, libro),
              );
            },
          );
        },
      ),
    );
  }
}

Future<List> cargarLibros() async {
  String data = await rootBundle.loadString('assets/data/libros.json');
  var json = jsonDecode(data);
  return json['libros'];
}

void mostrarDetalles(context, libro) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text(libro['titulo']),
        content: Text(
          'Autor: ${libro['autor']['nombre']}\n'
          'Año: ${libro['año']}\n'
          'Género: ${libro['género']}\n'
          'Páginas: ${libro['detalles']['páginas']}\n'
          'Editorial: ${libro['detalles']['editorial']}\n\n'
          '${libro['descripción']}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Aceptar'),
          ),
        ],
      );
    },
  );
}
