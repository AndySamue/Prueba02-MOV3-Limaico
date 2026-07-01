import 'package:flutter/material.dart';
import 'package:prueba_02/Screens/Lista.dart';
import 'package:prueba_02/Screens/LoginScreen.dart';
import 'package:prueba_02/Screens/RecomendacionesGuardadas.dart';
import 'package:prueba_02/Screens/RecomendacionesScreen.dart';
import 'package:prueba_02/Screens/RegistroScreen.dart';
import 'package:prueba_02/Screens/WelcomeScreen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  await Supabase.initialize(
    url: 'https://obnlnijsozpkzdeektob.supabase.co',
    publishableKey: 'sb_publishable_VcrrTxVfVfl80UV_DLnO1g_Bgc_M2bQ',
  );
  runApp(const MainApp());
}

final supabase = Supabase.instance.client;

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: "/",

      routes: {
        "/": (context) => Welcomescreen(),
        "/login": (context) => Loginscreen(),
        "/registro": (context) => Registroscreen(),
        "/recomendaciones": (context) => Recomendacionesscreen(),
        "/lista": (context) => Listascreen(),
        "/recomendaciones-guardadas": (context) =>
            Recomendacionesguardadasscreen(),
      },
    );
  }
}
