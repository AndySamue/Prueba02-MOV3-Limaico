import 'package:flutter/material.dart';
import 'package:prueba_02/Screens/BottomNav.dart';
import 'package:prueba_02/main.dart';

class Recomendacionesscreen extends StatelessWidget {
  const Recomendacionesscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: bottomNavBar(context, 0),
      body: Center(child: SizedBox(width: 300, child: formulario(context))),
    );
  }
}

Widget formulario(context) {
  TextEditingController id = TextEditingController();
  TextEditingController libro = TextEditingController();
  TextEditingController genero = TextEditingController();

  return (Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      TextField(
        controller: id,
        decoration: const InputDecoration(
          labelText: 'ID de la recomendación',
          border: OutlineInputBorder(),
        ),
      ),
      TextField(
        controller: libro,
        decoration: const InputDecoration(
          labelText: 'Libro',
          border: OutlineInputBorder(),
        ),
      ),
      TextField(
        controller: genero,
        decoration: const InputDecoration(
          labelText: 'Género',
          border: OutlineInputBorder(),
        ),
      ),
      ElevatedButton.icon(
        onPressed: () => guardar(context, id, libro, genero),
        label: Text('Guardar'),
        icon: Icon(Icons.save),
      ),
    ],
  ));
}

Future<void> guardar(context, id, libro, genero) async {
  try {
    await supabase.from('recomendaciones').insert({
      'id_recomendacion': id.text,
      'libro': libro.text,
      'genero': genero.text,
    });

    alerta(context, "Recomendación guardada.");
  } catch (e) {
    alerta(context, "Error al guardar la recomendación.");
  }
}

void alerta(BuildContext context, String mensaje) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        content: Text(mensaje),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Aceptar"),
          ),
        ],
      );
    },
  );
}
