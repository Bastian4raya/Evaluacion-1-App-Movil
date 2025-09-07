import 'package:flutter/material.dart';
import 'package:flutter_application_1/login_fields.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Inicio de sesión"),
      backgroundColor: const Color.fromARGB(255, 237, 179, 165)),
      body: SafeArea(
        // Para que no quede debajo del app
        child: Center(
          child: SingleChildScrollView(
            //Para que la pantalla se pueda scrollear
            padding: const EdgeInsets.all(16), //todo declarado en 16
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: LoginFields(),
            ),
          ),
        ),
      ),
    ); //Estructura base de toda pantalla movil
  }
}
