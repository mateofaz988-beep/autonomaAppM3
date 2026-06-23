import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class Leerscreen extends StatelessWidget {
  const Leerscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lista de Autos", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: lista(),
    );
  }
}


Future<List<dynamic>> leerFire() async {
  final ref = FirebaseDatabase.instance.ref();
  final snapshot = await ref.child('autos/').get();

  if (snapshot.exists) {
    return snapshot.children.map((child) {
      final data = Map.from(child.value as Map);
      return {
        "placa": child.key,
        "marca": data['marca'],
        "precio": data['precio']
      };
    }).toList();
  } else {
    print('No data available.');
    return [];
  }
}


Widget lista() {
  return FutureBuilder(
    future: leerFire(),
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(child: CircularProgressIndicator());
      }

      if (snapshot.hasData && snapshot.data!.isNotEmpty) {
        final data = snapshot.data!;

        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final item = data[index];

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: ListTile(
                leading: const Icon(Icons.directions_car, color: Colors.blueAccent),
                title: Text(
                  "Placa: ${item['placa']}", 
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Marca: ${item['marca']}"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => verMasAuto(context, item), 
              ),
            );
          },
        );
      } else {
        return const Center(child: Text("No hay datos disponibles"));
      }
    },
  );
}


void verMasAuto(BuildContext context, dynamic auto) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Row(
        children: [
          const Icon(Icons.info_outline, color: Colors.blueAccent),
          const SizedBox(width: 10),
          Text(
            "Detalles: ${auto['placa']}",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min, 
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _filaDetalle(Icons.branding_watermark, "Marca", "${auto['marca']}"),
          const SizedBox(height: 10),
          _filaDetalle(Icons.vpn_key, "Placa / ID", "${auto['placa']}"),
          const SizedBox(height: 10),
          _filaDetalle(Icons.monetization_on, "Precio", "\$${auto['precio']}", colorValor: Colors.green),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cerrar", style: TextStyle(fontWeight: FontWeight.bold)),
        )
      ],
    ),
  );
}


Widget _filaDetalle(IconData icono, String etiqueta, String valor, {Color? colorValor}) {
  return Row(
    children: [
      Icon(icono, size: 20, color: Colors.grey[600]),
      const SizedBox(width: 10),
      RichText(
        text: TextSpan(
          style: const TextStyle(color: Colors.black87, fontSize: 16),
          children: [
            TextSpan(text: "$etiqueta: ", style: const TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: valor, style: TextStyle(color: colorValor, fontWeight: colorValor != null ? FontWeight.bold : FontWeight.normal)),
          ],
        ),
      ),
    ],
  );
}