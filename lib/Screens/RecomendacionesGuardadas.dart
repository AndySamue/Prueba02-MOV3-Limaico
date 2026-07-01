import 'package:flutter/material.dart';
import 'package:prueba_02/Screens/BottomNav.dart';
import 'package:prueba_02/main.dart';

class Recomendacionesguardadasscreen extends StatelessWidget {
  const Recomendacionesguardadasscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: bottomNavBar(context, 2),
      body: FutureBuilder(
        future: cargarRecomendaciones(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Text('Error al cargar las recomendaciones.'),
            );
          }

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          List recomendaciones = snapshot.data as List;

          if (recomendaciones.isEmpty) {
            return const Center(
              child: Text('No hay recomendaciones guardadas.'),
            );
          }

          return ListView.builder(
            itemCount: recomendaciones.length,
            itemBuilder: (context, index) {
              var recomendacion = recomendaciones[index];
              return ListTile(
                title: Text(recomendacion['libro'] ?? ''),
                subtitle: Text(recomendacion['genero'] ?? ''),
              );
            },
          );
        },
      ),
    );
  }
}

Future<List> cargarRecomendaciones() async {
  final data = await supabase
      .from('recomendaciones')
      .select();
  return data;
}
