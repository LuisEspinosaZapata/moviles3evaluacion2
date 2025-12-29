import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> register(String email, String pass) async {
    await _auth.createUserWithEmailAndPassword(
      email: email,
      password: pass,
    );
  }

  Future<void> login(String email, String pass) async {
    await _auth.signInWithEmailAndPassword(
      email: email,
      password: pass,
    );
  }
}
