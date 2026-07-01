import 'package:flutter/material.dart';
import 'package:prueba_02/main.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Registroscreen extends StatelessWidget {
  const Registroscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: SizedBox(width: 300, child: formulario(context))),
    );
  }
}

Widget formulario(context) {
  TextEditingController correo = TextEditingController();
  TextEditingController contrasena = TextEditingController();
  TextEditingController nombre = TextEditingController();

  return (Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      TextField(
        controller: correo,
        decoration: const InputDecoration(
          labelText: 'Correo electrónico',
          border: OutlineInputBorder(),
          prefixIcon: Icon(Icons.email),
        ),
      ),
      TextField(
        controller: contrasena,
        obscureText: true,
        decoration: const InputDecoration(
          labelText: 'Contraseña',
          border: OutlineInputBorder(),
          prefixIcon: Icon(Icons.lock),
        ),
      ),
      TextField(
        controller: nombre,
        decoration: const InputDecoration(
          labelText: 'Nombre',
          border: OutlineInputBorder(),
          prefixIcon: Icon(Icons.person),
        ),
      ),

      ElevatedButton.icon(
        onPressed: () => registrar(context, correo, contrasena),
        label: Text('Registro'),
        icon: Icon(Icons.app_registration),
      ),
    ],
  ));
}

Future<void> registrar(context, correo, contrasena) async {
  try {
    await supabase.auth.signUp(
      email: correo.text,
      password: contrasena.text,
    );

    alerta(context, "Usuario registrado con éxito.");

    Navigator.pushNamed(context, "/login");
  } catch (e) {
    alerta(context, "Error al registrar el usuario.");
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