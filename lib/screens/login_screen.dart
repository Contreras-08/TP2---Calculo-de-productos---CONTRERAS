import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  String mensaje = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Bienvenido", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            TextField(controller: email, decoration: const InputDecoration(hintText: "Email", border: OutlineInputBorder())),
            const SizedBox(height: 10),
            TextField(controller: password, decoration: const InputDecoration(hintText: "Contraseña", border: OutlineInputBorder()), obscureText: true),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
              
                if (email.text.isEmpty || password.text.isEmpty) {
                  setState(() => mensaje = "Por favor, complete todos los campos");
                } 
                
                else if (email.text == "tomicontreras2008@gmail.com" && password.text == "ORT1234") {
                  setState(() => mensaje = "¡Datos correctos!");
                  context.go('/home'); 
                } 
                
                else {
                  setState(() => mensaje = "Usuario o contraseña incorrecta");
                }
              },
              child: const Text("Entrar"),
            ),
            const SizedBox(height: 10),
            
            
            Text(mensaje, style: TextStyle(color: mensaje == "¡Datos correctos!" ? Colors.green : Colors.red),
  ),
          ],
        ),
      ),
    );
  }
}