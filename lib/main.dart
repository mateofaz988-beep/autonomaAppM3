import 'package:app_12/screen/GuardarScreen.dart';
import 'package:app_12/screen/LeerScreen.dart';
import 'package:app_12/screen/Welcome.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screen/LoginScreen.dart';
import 'screen/RegistroScreen.dart';

 
 
Future<void> main() async {
  await Supabase.initialize(
    url: 'https://rolluripuhkegnlhecjr.supabase.co',
    publishableKey: 'sb_publishable_uQxlk6rvvN6Vr2MxGE43Qw_L9FLzwcy',
  );
  runApp(const AppFire());
}
 
final supabase = Supabase.instance.client;
 
class AppFire extends StatefulWidget {
  const AppFire({super.key});
 
  @override
  State<AppFire> createState() => _AppFireState();
}
 
class _AppFireState extends State<AppFire> {
 
bool modoOscuro = true;
 
void cambiarTema(){
  setState(() {
    modoOscuro = !modoOscuro;
  });
}
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      theme: modoOscuro ? ThemeData.dark(): ThemeData.light(),
      routes: {
        "/": (context) => WelcomeScreen( cambiarTema),
        "/login": (context) => const Loginscreen(),
       "/registro": (context) => const Registroscreen(),
        "/guardar": (context) => const Guardarscreen(),
       "/leer": (context) => const Leerscreen(),
      },
    );
  }
}
 