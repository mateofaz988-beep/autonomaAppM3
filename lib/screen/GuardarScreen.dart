import 'package:app_12/main.dart';
import 'package:flutter/material.dart';
 
class Guardarscreen extends StatelessWidget {
  const Guardarscreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Guardar")),
      body: Center(
        child: SingleChildScrollView(
          child: Container(width: 300, child: formulario()),
        ),
      ),
    );
  }
}
 
class formulario extends StatefulWidget {
  const formulario({super.key});
 
  @override
  State<formulario> createState() => _formularioState();
}
 
class _formularioState extends State<formulario> {
 
  TextEditingController placa = TextEditingController();
    TextEditingController marca = TextEditingController();
    TextEditingController precio = TextEditingController();
 
 
 
bool ver = false;
 
void cambiarVer(){
 setState(() {
   ver = !ver;
 });
 
}
 
 
 
  @override
  Widget build(BuildContext context) {
   
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 15),
        TextField(
          controller: placa,
          decoration: const InputDecoration(hintText: "Placa"),
        ),
        const SizedBox(height: 15),
        TextField(
          controller: marca,
          decoration: const InputDecoration(hintText: "Marca"),
        ),
        const SizedBox(height: 15),
        TextField(
          controller: precio,
          obscureText: ver,
          decoration: InputDecoration(
            hintText: "Precio",
            prefix: Icon(Icons.price_change),
            suffix: IconButton(
              onPressed: () => cambiarVer(),
              icon: ver? Icon(Icons.remove_red_eye) : Icon(Icons.remove_red_eye_outlined),
            ),
          ),
        ),
 
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: () => guardar(placa, marca, precio),
          label: const Text("Guardar"),
          icon: const Icon(Icons.save),
        ),
 
        FilledButton(
          onPressed: () => Navigator.pushNamed(context, "/leer"),
          child: Text("Leer"),
        ),
      ],
    );
  }
}
 
Future<void> guardar(placa, marca, precio) async {
  await supabase.from('autos').insert({
    'placa': placa.text,
    'marca': marca.text,
    'precio': double.parse(precio.text),
  });
}
 
 