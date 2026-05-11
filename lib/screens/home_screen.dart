import 'package:flutter/material.dart';
import 'package:tp1_login_contreras/modals.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    Product miProducto = Product(
      name: "Tomas Contreras",
      email: "tomicontreras2008@gmail.com",
      pass: "ORT1234"
    );

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Bienvenido: ${miProducto.name}'), 
            const SizedBox(height: 20,),
            Text('Producto: ${miProducto.name}'), 
            Text('Email: ${miProducto.email}'), 
            Text('Descripción: ${miProducto.pass}') 
          ],
        ),
      ),
    );
  }
}