import 'package:flutter/material.dart';
import '../services/db_service.dart';

class TransferScreen extends StatelessWidget {
  const TransferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final id = TextEditingController();
    final nombre = TextEditingController();
    final monto = TextEditingController();
    final db = DBService();

    return Scaffold(
      appBar: AppBar(title: const Text("Transferencias")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: id, decoration: const InputDecoration(labelText: "ID Transferencia")),
            TextField(controller: nombre, decoration: const InputDecoration(labelText: "Destinatario")),
            TextField(controller: monto, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Monto")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await db.saveTransfer(id.text, nombre.text, double.parse(monto.text));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Transferencia guardada")),
                );
              },
              child: const Text("Guardar"),
            ),
          ],
        ),
      ),
    );
  }
}
