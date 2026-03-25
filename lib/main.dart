import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';

//TFS - Licea Langarica
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: PantallaLogin(),
    ),
  );
}

class PantallaLogin extends StatefulWidget {
  const PantallaLogin({super.key});

  @override
  State<PantallaLogin> createState() => _PantallaLoginState();
}

class _PantallaLoginState extends State<PantallaLogin> {
  final correoCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  bool Login = true;

  Future<void> submit() async {
    try {
      final conexion = FirebaseAuth.instance;
      if (Login) {
        await conexion.signInWithEmailAndPassword(
          email: correoCtrl.text,
          password: passCtrl.text,
        );
      } else {
        await conexion.createUserWithEmailAndPassword(
          email: correoCtrl.text,
          password: passCtrl.text,
        );
      }
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Exito")));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(25),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Icon(Icons.people, size: 80, color: Colors.indigo),
                Text(
                  Login ? "Bienvenido" : "Registro",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: correoCtrl,
                  decoration: InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: passCtrl,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Contraseña",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: submit,
                    child: Text(Login ? "Ingresar" : "Registrarse"),
                  ),
                ),
                TextButton(
                  onPressed: () => setState(() => Login = !Login),
                  child: Text(
                    Login
                        ? "No tienes Cuenta? Registrate"
                        : "Ingresar con Cuenta",
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}