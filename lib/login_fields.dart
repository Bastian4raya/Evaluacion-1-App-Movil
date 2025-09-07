import 'package:flutter/material.dart';
import 'package:flutter_application_1/task_screen.dart';

class LoginFields extends StatefulWidget {
  const LoginFields({super.key});

  @override
  State<LoginFields> createState() => _LoginFieldsState();
}

class _LoginFieldsState extends State<LoginFields> {
  final _formkey = GlobalKey<FormState>(); // Para validar
  final _emailCtrl =
      TextEditingController(); // Controladores para editar el email
  final _passCtrl =
      TextEditingController(); // Controladores para editar la contraseña

  bool _obscure = true; // Bandera para jugar con el texto de la contraseña
  bool _loading = false; // Para cuando esta cargando
  String? _error; // Para mostrar errores

  @override
  void dispose() {
    _emailCtrl.dispose(); // dispose = Liberar recursos
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus(); //se cierra el teclado
    final ok = _formkey.currentState?.validate() ?? false;
    if (!ok) return; //Si no es valido no continua

    setState(() {
      _loading = true;
      _error = null;
    });

    // Moverse de una pantalla a otra
    try {
      await Future.delayed(const Duration(microseconds: 600));
      if (!mounted) return;
    //Agregar el correo al mensaje de bienvenida en TaskScreen
      Navigator.of(context).pushReplacement(
      MaterialPageRoute(
      builder: (_) => TaskScreen(email: _emailCtrl.text.trim()), //Aqui se pasa el email
    ),
);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = "Credenciales invalidas o error de red");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No pudimos iniciar sesion")),
      );
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  Widget build(BuildContext context) {
    return AutofillGroup(
      child: Form(
        key: _formkey,
        autovalidateMode: AutovalidateMode
            .onUserInteraction, //Errores por interacciones del usuario
        child: Column(
          crossAxisAlignment: CrossAxisAlignment
              .stretch, //Para que los widget se estiren al ancho disponible
          mainAxisSize: MainAxisSize.min, //El alto necesario
          children: [
            Center(
              child: Image.network(
                "https://i.ibb.co/m5fMygCZ/redes.webp", // Aqui se coloca la imagen "Logo"
                height: 300, //altura estatica
                fit: BoxFit.contain, // Mantenga la proporcion de la imagen
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              "Bienvenido a nuestra pasteleria",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),

            TextFormField(
              enabled: !_loading, // Si esta cargando no se puede editar
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress, //Validar el correo
              textCapitalization: TextCapitalization.none,
              autocorrect: false,
              enableSuggestions: true,
              autofillHints: const [AutofillHints.email],
              decoration: const InputDecoration(
                labelText: "Email",
                hintText: "Ejemplo@ejemplo.com",
                prefixIcon: Icon(Icons.email_outlined),
                border: OutlineInputBorder(),
              ),
              validator: (v) {
                final value = v?.trim() ?? '';
                if (value.isEmpty) return "Ingresa tu correo";
                final emailOk = RegExp(r'^\S+@\S+\.\S+$').hasMatch(value);
                return emailOk ? null : "Correo invalido";
              },
              textInputAction: TextInputAction
                  .next, //En el teclado le muestra la tecla siguiente
              onFieldSubmitted: (_) =>
                  FocusScope.of(context).nextFocus(), //Pasa al siguiente campo
            ),
            const SizedBox(height: 12), //Una cajita que separa elementos
            //Contraseña
            TextFormField(
              enabled: !_loading,
              controller: _passCtrl,
              obscureText: _obscure, //Para ocultar el texto
              enableSuggestions: false,
              autocorrect: false,
              autofillHints: const [AutofillHints.password],
              decoration: InputDecoration(
                labelText:
                    "Contraseña", //Para poder mostrar y ocultar contraseña
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.lock_outline_rounded),
                suffixIcon: IconButton(
                  onPressed: () => setState(() => _obscure = !_obscure),
                  icon: Icon(
                    _obscure ? Icons.visibility : Icons.visibility_off,
                  ),
                  tooltip: _obscure ? "Mostrar" : "Ocultar", // Como un if
                ),
              ),
              validator: (v) {
                if (v == null || v.isEmpty) return "Ingresa la contraseña";
                if (v.length < 6) return "Minimo de 6 Caracteres";
                return null; //Valida la contraseña
              },
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 8),

            //Para mostrar mensajes de error
            if (_error != null)
              Text(
                _error!,
                style: const TextStyle(color: Colors.red),
                textAlign: TextAlign.center,
              ),
            const SizedBox(height: 16),

            SizedBox(
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 216, 119, 104),
                  foregroundColor: Colors.black,
                  textStyle: const TextStyle(fontSize: 20),
                ),
                onPressed: _loading ? null : _submit,
                child: _loading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      ) : const Text("Ingresar"),
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _loading ? null : () {},
              child: const Text("¿Olvidaste tu contraseña?"),
              style: TextButton.styleFrom(
                foregroundColor: const Color.fromARGB(255, 60, 29, 24),
              ),
            )
          ],
        ), //Primera columna
      ),
    );
  }
}
