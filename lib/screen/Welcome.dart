import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  final cambiarTema;
  const WelcomeScreen( this.cambiarTema  ,{super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [ IconButton(onPressed: ()=>cambiarTema(), icon: Icon(Icons.brightness_1),)],
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/icons/fondo.png'), 
            fit: BoxFit.cover, 
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, "/login"),
                child: const Text("Login"),
              ),
              FilledButton(
                onPressed: () => Navigator.pushNamed(context, "/registro"),
                child: const Text("Registro"), 
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () => Navigator.pushNamed(context, "/guardar"),
                child: const Text("Guardar"), 
              ),
            ],
          ),
        ),
      ),
    );
  }
}