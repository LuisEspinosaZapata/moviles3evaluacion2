import 'package:firebase_database/firebase_database.dart';

class DBService {
  final db = FirebaseDatabase.instance.ref("transferencias");

  Future<void> saveTransfer(String id, String nombre, double monto) async {
    await db.push().set({
      "id": id,
      "destinatario": nombre,
      "monto": monto,
      "fecha": DateTime.now().toString(),
    });
  }
}
