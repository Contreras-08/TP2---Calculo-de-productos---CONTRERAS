import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ResultadosScreen extends StatelessWidget {
  // Recibimos el mapa con todos los datos calculados
  final Map<String, dynamic> datos;

  const ResultadosScreen({super.key, required this.datos});

  @override
  Widget build(BuildContext context) {
    // Sacamos cada valor del mapa
    int totalProductos = datos['totalProductos'];

    String nombreMasCaro = datos['nombreMasCaro'];
    String descripcionMasCaro = datos['descripcionMasCaro'];
    double precioMasCaro = datos['precioMasCaro'];

    String nombreMasBarato = datos['nombreMasBarato'];
    String descripcionMasBarato = datos['descripcionMasBarato'];
    double precioMasBarato = datos['precioMasBarato'];

    String nombreMayorCantidad = datos['nombreMayorCantidad'];
    String descripcionMayorCantidad = datos['descripcionMayorCantidad'];
    int mayorCantidad = datos['mayorCantidad'];

    String nombreMenorCantidad = datos['nombreMenorCantidad'];
    String descripcionMenorCantidad = datos['descripcionMenorCantidad'];
    int menorCantidad = datos['menorCantidad'];

    double precioPromedio = datos['precioPromedio'];

    return Scaffold(
      appBar: AppBar(title: const Text('Resultados')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Total de productos cargados: $totalProductos',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            // Más caro
            const Text(
              'Producto más caro',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text('Nombre: $nombreMasCaro'),
            Text('Descripción: $descripcionMasCaro'),
            Text('Precio: \$${precioMasCaro.toStringAsFixed(2)}'),
            const Divider(height: 32),

            // Más barato
            const Text(
              'Producto más barato',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text('Nombre: $nombreMasBarato'),
            Text('Descripción: $descripcionMasBarato'),
            Text('Precio: \$${precioMasBarato.toStringAsFixed(2)}'),
            const Divider(height: 32),

            // Mayor cantidad
            const Text(
              ' Mayor cantidad en stock',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text('Nombre: $nombreMayorCantidad'),
            Text('Descripción: $descripcionMayorCantidad'),
            Text('Cantidad: $mayorCantidad'),
            const Divider(height: 32),

            // Menor cantidad
            const Text(
              'Menor cantidad en stock',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text('Nombre: $nombreMenorCantidad'),
            Text('Descripción: $descripcionMenorCantidad'),
            Text('Cantidad: $menorCantidad'),
            const Divider(height: 32),

            // Precio promedio
            const Text(
              'Precio promedio',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text('\$${precioPromedio.toStringAsFixed(2)}'),
            const SizedBox(height: 30),

            // Botón para volver a cargar más productos
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => context.go('/home'),
                child: const Text('Volver'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}