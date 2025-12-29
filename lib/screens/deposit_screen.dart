import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import '../models/deposito.dart';

class DepositScreen extends StatefulWidget {
  const DepositScreen({super.key});

  @override
  State<DepositScreen> createState() => _DepositScreenState();
}

class _DepositScreenState extends State<DepositScreen> {
  final DatabaseReference db =
      FirebaseDatabase.instance.ref("transferencias");

  List<Deposito> lista = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    cargarDepositos();
  }

  void cargarDepositos() {
    db.onValue.listen((event) {
      final data = event.snapshot.value;

      if (data != null) {
        final Map<dynamic, dynamic> map =
            data as Map<dynamic, dynamic>;

        final temp = <Deposito>[];

        map.forEach((key, value) {
          final destinatario = value['destinatario'];
          final monto = value['monto'];
          final id = value['id'];

          if (destinatario != null && monto != null && id != null) {
            temp.add(
              Deposito(
                id: id.toString(),
                destinatario: destinatario.toString(),
                monto: int.parse(monto.toString()),
              ),
            );
          }
        });

        setState(() {
          lista = temp;
          loading = false;
        });
      } else {
        setState(() {
          lista = [];
          loading = false;
        });
      }
    });
  }

  void mostrarDetalle(Deposito deposito) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Detalle del Depósito"),
        content: Text(
          "ID: ${deposito.id}\n"
          "Destinatario: ${deposito.destinatario}\n"
          "Monto: \$${deposito.monto}",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cerrar"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Depósitos")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : lista.isEmpty
              ? const Center(child: Text("No hay depósitos"))
              : ListView.builder(
                  itemCount: lista.length,
                  itemBuilder: (_, i) {
                    final deposito = lista[i];
                    return Card(
                      margin: const EdgeInsets.all(8),
                      child: ListTile(
                        leading: const Icon(Icons.account_balance),
                        title: Text(deposito.destinatario),
                        subtitle: Text("ID: ${deposito.id}"),
                        trailing: Text(
                          "\$${deposito.monto}",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold),
                        ),
                        onTap: () => mostrarDetalle(deposito),
                      ),
                    );
                  },
                ),
    );
  }
}
