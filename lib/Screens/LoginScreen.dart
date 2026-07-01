import 'package:flutter/material.dart';
import 'package:prueba_02/main.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});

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
      ElevatedButton.icon(
        onPressed: () => login(context, correo, contrasena),
        label: Text('Login'),
        icon: Icon(Icons.login),
      ),
    ],
  ));
}

Future<void> login(context, correo, contrasena) async {
  try {
    await supabase.auth.signInWithPassword(
      email: correo.text,
      password: contrasena.text,
    );

    alerta(context, "Inicio de sesión exitoso.");

    Navigator.pushNamed(context, "/recomendaciones");
  } catch (e) {
    alerta(context, "Error al autenticar el usuario.");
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