import 'package:app_12/screen/LeerScreen.dart';
import 'package:app_12/screen/Welcome.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'screen/LoginScreen.dart';
import 'screen/RegistroScreen.dart';
import 'screen/guardarscreen.dart';

Future<void> main() async {

   await Supabase.initialize(
    url: 'https://cvegijuelerfzlqpyrrm.supabase.co',
    publishableKey: 'sb_publishable_1ZemwehNNph6YvqDqponCg_pndNtCKm',
  );

  runApp(const AppFire());
}

final supabase = Supabase.instance.client;

///////////
class AppFire extends StatelessWidget {
  const AppFire({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      theme: ThemeData.dark(),
      routes: {
        "/": (context) => const WelcomeScreen(),
        "/login": (context) => const Loginscreen(),
       "/registro": (context) => const Registroscreen(),
        "/guardar": (context) => const Guardarscreen(),
       "/leer": (context) => const Leerscreen(),
      },
    );
  }
}