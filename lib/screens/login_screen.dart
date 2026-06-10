import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tp1_login_contreras/modals.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controladores para leer lo que escribe el usuario
  TextEditingController campoUsuario = TextEditingController();
  TextEditingController campoPass = TextEditingController();

  // Mensaje que se muestra debajo del botón
  String mensaje = '';

  void intentarLogin() {
    String usuarioIngresado = campoUsuario.text.trim();
    String passIngresada = campoPass.text.trim();

    // Validación: campos vacíos
    if (usuarioIngresado.isEmpty || passIngresada.isEmpty) {
      setState(() {
        mensaje = 'Completá todos los campos';
      });
      return;
    }

    // Validación: comparar con el usuario hardcodeado
    if (usuarioIngresado == usuarioCorrecto.usuario &&
        passIngresada == usuarioCorrecto.pass) {
      setState(() {
        mensaje = '¡Ingreso correcto!';
      });
      context.go('/home');
    } else {
      setState(() {
        mensaje = 'Usuario o contraseña incorrectos';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Iniciar sesión',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            // Campo usuario
            TextField(
              controller: campoUsuario,
              decoration: const InputDecoration(
                labelText: 'Usuario',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            // Campo contraseña
            TextField(
              controller: campoPass,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Contraseña',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // Botón ingresar
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: intentarLogin,
                child: const Text('Ingresar'),
              ),
            ),
            const SizedBox(height: 12),

            // Mensaje de error o éxito
            Text(
              mensaje,
              style: TextStyle(
                color: mensaje == '¡Ingreso correcto!'
                    ? Colors.green
                    : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}