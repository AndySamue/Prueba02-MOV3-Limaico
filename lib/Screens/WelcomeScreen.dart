import 'package:flutter/material.dart';

class Welcomescreen extends StatelessWidget {
  const Welcomescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FilledButton(
                onPressed: () => Navigator.pushNamed(context, '/login'),
                child: Text('Login'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/registro'),
                child: Text('Registro'),
              ),

              SizedBox(height: 40,),

              Text('Nombre: Andy Limaico'),
              Text('Github: AndySamue'),
            ],
          ),
        ),
      ),
    );
  }
}
