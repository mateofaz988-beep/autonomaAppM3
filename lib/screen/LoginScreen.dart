import 'package:app_12/main.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
 
class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container( // Corregido: era child, no widthFactor
          width: 300,
          child: formulario(context), // Se pasa el context para la navegación
        ),
      ),
    );
  }
}
 
Widget formulario(BuildContext context) {
  TextEditingController correo = TextEditingController();
  TextEditingController contrasenia = TextEditingController();
 
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      TextField(
        controller: correo, // Controladores asignados
        decoration: const InputDecoration(hintText: "Correo"),
      ),
      const SizedBox(height: 15),
      TextField(
        controller: contrasenia, // Controladores asignados
        obscureText: true,
        decoration: const InputDecoration(hintText: "Contraseña"),
      ),
      const SizedBox(height: 20),
      FilledButton.icon(
        onPressed: () => login(context, correo, contrasenia),
        label: const Text("Login"),
        icon: const Icon(Icons.login),
      ),
    ],
  );
}
 
Future<void> login(context, correo, contrasenia) async {
  final AuthResponse res = await supabase.auth.signInWithPassword(
  email: correo.text,
  password: contrasenia.text,
);
final Session? session = res.session;
final User? user = res.user;
 
Navigator.pushNamed(context, "/guardar");
}